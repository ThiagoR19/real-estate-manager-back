const test = require("node:test")
const assert = require("node:assert/strict")

for (const variable of ["DB_HOST", "DB_USER", "DB_NAME", "TOKEN_SECRET", "FRONT_URL", "PORT"]) {
  process.env[variable] ||= "test"
}

const db = require("../db/conexion")
const inquilinos = require("../api/inquilinos/inquilinos.service")
const agentes = require("../api/agentes/agentes.service")
const reportes = require("../api/reportes/reportes.service")
const admins = require("../api/admins/admins.service")
const { inquilinosQuerySchema } = require("../api/inquilinos/inquilinos.schema")
const { calendarioQuerySchema } = require("../api/visitas/visitas.schema")

function capturar(t, filas = []) {
  const consultas = []
  t.mock.method(db, "execute", async (sql, parametros) => {
    consultas.push({ sql, parametros })
    return [sql.includes("COUNT(*)") ? [{ total: filas.length }] : filas]
  })
  return consultas
}

test("los filtros de inquilinos llegan al listado y al conteo", async (t) => {
  const consultas = capturar(t)
  await inquilinos.listar({ idInmobi: 3 }, { idPropiedad: 7, estado: "inactivo", vencimiento: "30dias", page: 1, limit: 1 })
  assert.equal(consultas.length, 2)
  for (const { sql, parametros } of consultas) {
    assert.match(sql, /COALESCE\(i\.idPropiedad, c\.idPropiedad\) = \?/)
    assert.match(sql, /i\.activo = FALSE/)
    assert.match(sql, /ec\.nombre = 'Vigente'/)
    assert.match(sql, /c\.fechaFin BETWEEN \? AND \?/)
    assert.ok(parametros.includes(7))
  }
  assert.match(consultas.find(({ sql }) => sql.includes("COUNT(*)")).sql, /LEFT JOIN contratos c/)
})

test("el esquema de inquilinos solo acepta los valores de filtro conocidos", () => {
  assert.equal(inquilinosQuerySchema.parse({ estado: "", vencimiento: "mes" }).vencimiento, "mes")
  assert.equal(inquilinosQuerySchema.safeParse({ estado: "otro" }).success, false)
  assert.equal(inquilinosQuerySchema.safeParse({ activo: "1" }).success, false)
})

test("agentes filtra por zona y por estado de la cuenta", async (t) => {
  const consultas = capturar(t)
  await agentes.listar({ rol: 2, idInmobi: 3 }, { idArea: 5, estado: "PENDIENTE_ACTIVACION", page: 1, limit: 1 })
  for (const { sql, parametros } of consultas) {
    assert.match(sql, /a\.idArea = \?/)
    assert.match(sql, /u\.fechaActivacion IS NULL/)
    assert.ok(parametros.includes(5))
  }
})

test("reportes pendientes excluye los resueltos y respeta la propiedad", async (t) => {
  const consultas = capturar(t)
  await reportes.listar({ rol: 2, idInmobi: 3 }, { idPropiedad: 9, pendientes: "1", page: 1, limit: 1 })
  for (const { sql, parametros } of consultas) {
    assert.match(sql, /er\.nombre = 'Resuelto'/)
    assert.match(sql, /r\.idPropiedad = \?/)
    assert.ok(parametros.includes(9))
  }
})

test("los admins se pueden listar por inmobiliaria", async (t) => {
  const consultas = capturar(t)
  await admins.listar({ idInmobiliaria: 4, page: 1, limit: 10 })
  for (const { sql, parametros } of consultas) {
    assert.match(sql, /u\.idInmobiliaria = \?/)
    assert.ok(parametros.includes(4))
  }
})

test("el calendario exige un período acotado", () => {
  assert.ok(calendarioQuerySchema.safeParse({ desde: "2026-10-27", hasta: "2026-12-07" }).success)
  assert.equal(calendarioQuerySchema.safeParse({ desde: "2026-11-01", hasta: "2026-12-31" }).success, false)
  assert.equal(calendarioQuerySchema.safeParse({ desde: "2026-11-10", hasta: "2026-11-01" }).success, false)
  assert.equal(calendarioQuerySchema.safeParse({ desde: "2026-11-01" }).success, false)
})
