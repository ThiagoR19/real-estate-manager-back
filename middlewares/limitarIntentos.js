const { fallo } = require("../utils/res")

function limitarIntentos({ maximo, ventanaMs, clave = (req) => req.ip }) {
  const intentosPorClave = new Map()

  function eliminarIntentosVencidos() {
    const ahora = Date.now()

    for (const [identificador, registro] of intentosPorClave) {
      if (registro.reinicio <= ahora) {
        intentosPorClave.delete(identificador)
      }
    }
  }

  setInterval(eliminarIntentosVencidos, ventanaMs).unref()

  return (req, res, next) => {
    const identificador = clave(req)
    const ahora = Date.now()
    let registro = intentosPorClave.get(identificador)

    if (!registro || registro.reinicio <= ahora) {
      registro = {
        fallidos: 0,
        reinicio: ahora + ventanaMs,
      }
      intentosPorClave.set(identificador, registro)
    }

    if (registro.fallidos >= maximo) {
      const segundosHastaElReinicio = Math.ceil((registro.reinicio - ahora) / 1000)
      res.set("Retry-After", String(segundosHastaElReinicio))
      return fallo(res, "DEMASIADOS_INTENTOS")
    }

    res.on("finish", () => {
      const esErrorDeCliente = res.statusCode >= 400 && res.statusCode < 500
      const fueBloqueado = res.statusCode === 429

      if (esErrorDeCliente && !fueBloqueado) {
        registro.fallidos++
      }
    })

    next()
  }
}

const QUINCE_MINUTOS = 15 * 60 * 1000

function normalizar(valor) {
  return String(valor ?? "").trim().toLowerCase()
}

const limitarLogin = [
  limitarIntentos({
    maximo: 20,
    ventanaMs: QUINCE_MINUTOS,
  }),
  limitarIntentos({
    maximo: 5,
    ventanaMs: QUINCE_MINUTOS,
    clave: (req) => `${req.ip}:${normalizar(req.body?.usuario)}`,
  }),
]

const limitarVerificacion = [
  limitarIntentos({
    maximo: 20,
    ventanaMs: QUINCE_MINUTOS,
  }),
  limitarIntentos({
    maximo: 5,
    ventanaMs: QUINCE_MINUTOS,
    clave: (req) => `${req.ip}:${req.params.codigo}`,
  }),
]

module.exports = { limitarIntentos, limitarLogin, limitarVerificacion }
