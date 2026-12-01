const express = require('express');
require("dotenv/config")

const PORT = process.env.PORT
const path = require("path");
const app = express()

const corsConfig = require("./middlewares/cors")
const autenticar = require("./middlewares/autenticar")
const apiRouter = require("./api/api")
const { descargarFoto } = require("./api/perfil/perfil.controller")
const { descargarImagen } = require("./api/reportes/reportes.controller")

const { programarFinalizacion } = require("./api/contratos/contratos.service")
const { fallo, responderError } = require("./utils/res")
const { iniciarSocket } = require("./sockets/sockets")

const variablesRequeridas = ["DB_HOST", "DB_USER", "DB_NAME", "TOKEN_SECRET", "FRONT_URL", "PORT"]

for (const variable of variablesRequeridas) {
  if (!process.env[variable]) throw new Error(`Falta la variable ${variable} en el .env`)
}

app.use(corsConfig)
app.use(express.json())

const carpetasPublicas = ["inmobiliarias", "logos", "propiedades"]
for (const carpeta of carpetasPublicas) {
  app.use(`/uploads/${carpeta}`, express.static(path.join(__dirname, "uploads", carpeta)))
}

app.get("/uploads/perfiles/:nombre", autenticar, descargarFoto)
app.get("/uploads/reportes/:nombre", autenticar, descargarImagen)

app.use('/api', apiRouter);

app.use((req, res, next) => {
  if (res.headersSent) {
    return next()
  }

  console.log("El usuario intentó acceder a ", req.path)
  return fallo(res, "NO_ENCONTRADO", { mensaje: "La ruta no existe" })
})

app.use(responderError)

const servidor = app.listen(PORT, (e) => {
  if (e) { console.log(e); process.exit(1) }
  console.log(`Server corriendo en http://localhost:${PORT}`)
  programarFinalizacion()
})

iniciarSocket(servidor)
