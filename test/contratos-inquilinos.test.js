const test = require("node:test")
const assert = require("node:assert/strict")

for (const variable of ["DB_HOST", "DB_USER", "DB_NAME", "TOKEN_SECRET", "FRONT_URL", "PORT"]) {
  process.env[variable] ||= "test"
}

const db = require("../db/conexion")
const contratos = require("../api/contratos/contratos.service")

function conexionFalsa() {
  const consultas = []
  return {
    consultas,
    async beginTransaction() {},
    async commit() {},
    async rollback() {},
    release() {},
    async execute(sql, parametros) {
      consultas.push({ sql, parametros })
      if (sql.includes("FROM propiedades p WHERE")) return [[{ id: 9 }]]
      if (sql.includes("FROM personas per")) return [[
        { id: 1, esPropietario: 1, esInquilino: 0, esPersonal: 0 },
        { id: 2, esPropietario: 0, esInquilino: 1, esPersonal: 0 },
      ]]
      if (sql.includes("FROM tiposContratos")) return [[{ id: 2, nombre: "Alquiler" }]]
      if (sql.includes("FROM estadosContratos")) return [[{ id: 1, nombre: "Borrador" }, { id: 2, nombre: "Vigente" }, { id: 4, nombre: "Rescindido" }]]
      if (sql.includes("FROM tiposParticipacion")) return [[{ id: 1, nombre: "Propietario" }, { id: 2, nombre: "Inquilino" }]]
      if (sql.includes("INSERT INTO contratos")) return [{ insertId: 55 }]
      if (sql.includes("SELECT nombre, idAgente FROM propiedades")) return [[{ nombre: "Casa", idAgente: null }]]
      return [[]]
    },
  }
}

const alquiler = {
  idPropiedad: 9, tipo: "Alquiler", estado: "Vigente", fechaInicio: "2026-12-01", fechaFin: "2027-11-30",
  montoAcordado: 100, periodicidadPago: "MENSUAL",
  participantes: [{ idPersona: 1, rol: "Propietario" }, { idPersona: 2, rol: "Inquilino" }],
}

test("un alquiler vigente asigna la propiedad a sus inquilinos", async (t) => {
  const conexion = conexionFalsa()
  t.mock.method(db, "getConnection", async () => conexion)
  t.mock.method(db, "execute", async () => [[]])
  await contratos.crear({ idInmobi: 3, id: 1 }, alquiler)
  const asignacion = conexion.consultas.find(({ sql }) => sql.includes("UPDATE inquilinos SET idPropiedad = ?"))
  assert.ok(asignacion)
  assert.deepEqual(asignacion.parametros, [9, 3, 55, 3])
})

test("un alquiler en borrador todavía no asigna inquilinos", async (t) => {
  const conexion = conexionFalsa()
  t.mock.method(db, "getConnection", async () => conexion)
  t.mock.method(db, "execute", async () => [[]])
  await contratos.crear({ idInmobi: 3, id: 1 }, { ...alquiler, estado: "Borrador" })
  assert.equal(conexion.consultas.some(({ sql }) => sql.includes("UPDATE inquilinos")), false)
})
