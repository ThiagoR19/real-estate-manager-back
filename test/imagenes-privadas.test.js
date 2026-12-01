const assert = require("node:assert/strict")
const { once } = require("node:events")
const fs = require("node:fs/promises")
const path = require("node:path")
const test = require("node:test")
const express = require("express")
const sharp = require("sharp")

const db = require("../db/conexion")
const { AGENTE } = require("../config/roles")
const autenticar = require("../middlewares/autenticar")
const { descargarFoto } = require("../api/perfil/perfil.controller")
const { descargarImagen } = require("../api/reportes/reportes.controller")
const archivos = require("../utils/archivos")
const { guardarLote } = require("../utils/adjuntos")
const { responderError } = require("../utils/res")
const { crearTokenS } = require("../utils/token")

test("las imágenes privadas se guardan en storage y requieren autorización para verlas", async (t) => {
  process.env.TOKEN_SECRET = "prueba-imagenes-privadas"
  const data = await sharp({ create: { width: 1, height: 1, channels: 3, background: "red" } }).png().toBuffer()
  const [perfil] = await guardarLote([{ data }], "perfiles")
  t.after(() => archivos.eliminar("perfiles", perfil.nombre))
  const [reporte] = await guardarLote([{ data }], "reportes")
  t.after(() => archivos.eliminar("reportes", reporte.nombre))

  const raiz = path.resolve(__dirname, "..")
  const rutaPerfil = path.join(raiz, "storage", "perfiles", perfil.nombre)
  const rutaReporte = path.join(raiz, "storage", "reportes", reporte.nombre)
  const rutaAnterior = path.join(raiz, "uploads", "reportes", reporte.nombre)
  const bytesPerfil = await fs.readFile(rutaPerfil)
  const bytesReporte = await fs.readFile(rutaReporte)
  let autorizado = true
  t.mock.method(db, "execute", async (sql, parametros) => {
    if (sql.includes("sesionesRevocadas")) return [[]]
    if (sql.includes("u.fechaActivacion")) return [[{ idRol: AGENTE, idInmobiliaria: 1 }]]
    if (sql.includes("SELECT p.fotoPerfil")) return [autorizado ? [{ fotoPerfil: parametros[1] }] : []]
    if (sql.includes("FROM reportesImagenes ri")) return [autorizado ? [{ nombre: parametros[1] }] : []]
    throw new Error("Consulta inesperada")
  })

  const app = express()
  app.get("/uploads/perfiles/:nombre", autenticar, descargarFoto)
  app.get("/uploads/reportes/:nombre", autenticar, descargarImagen)
  app.use(responderError)
  const servidor = app.listen(0, "127.0.0.1")
  t.after(() => servidor.close())
  await once(servidor, "listening")
  const origen = `http://127.0.0.1:${servidor.address().port}`
  const token = crearTokenS("Ana", "Pérez", AGENTE, 1, 1)
  const pedir = (ruta) => fetch(`${origen}${ruta}`, { headers: { Authorization: `Bearer ${token}` } })
  const urlPerfil = `/uploads/perfiles/${perfil.nombre}`
  const urlReporte = `/uploads/reportes/${reporte.nombre}`

  for (const [url, bytes] of [[urlPerfil, bytesPerfil], [urlReporte, bytesReporte]]) {
    assert.equal((await fetch(`${origen}${url}`)).status, 401)
    const respuesta = await pedir(url)
    assert.equal(respuesta.status, 200)
    assert.equal(respuesta.headers.get("content-type"), "image/webp")
    assert.deepEqual(Buffer.from(await respuesta.arrayBuffer()), bytes)
  }

  autorizado = false
  assert.equal((await pedir(urlPerfil)).status, 404)
  assert.equal((await pedir(urlReporte)).status, 404)
  autorizado = true

  await fs.mkdir(path.dirname(rutaAnterior), { recursive: true })
  await fs.rename(rutaReporte, rutaAnterior)
  const anterior = await pedir(urlReporte)
  assert.equal(anterior.status, 200)
  assert.deepEqual(Buffer.from(await anterior.arrayBuffer()), bytesReporte)
  await archivos.eliminar("reportes", reporte.nombre)
  const faltante = await pedir(urlReporte)
  assert.equal(faltante.status, 404)
  assert.equal((await faltante.json()).error.codigo, "NO_ENCONTRADO")
})
