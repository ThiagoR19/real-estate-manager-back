const fileUpload = require("express-fileupload")
const { fallo } = require("../utils/res")

function recibirArchivos(campoArchivo, { maximo = 1, megabytes = 2, permitirTitulo = false } = {}) {
  const procesarCarga = fileUpload({
    limits: {
      fileSize: megabytes * 1024 * 1024,
      files: maximo + 1,
      fields: permitirTitulo ? 2 : 1,
    },
    createParentPath: true
  })

  function validarArchivos(req, res, next) {
    const camposDeTexto = Object.keys(req.body || {})
    const camposDeArchivo = Object.keys(req.files || {})

    if (
      camposDeTexto.some((nombre) => !permitirTitulo || nombre !== "titulo") ||
      camposDeArchivo.some((nombre) => nombre !== campoArchivo)
    ) {
      return fallo(res, "DATOS_INVALIDOS", {
        mensaje: `Solo se admite el campo de archivo ${campoArchivo}`,
      })
    }

    const valorDelCampo = req.files?.[campoArchivo] || []
    const archivos = Array.isArray(valorDelCampo) ? valorDelCampo : [valorDelCampo]
    const titulo = permitirTitulo && req.body?.titulo

    if (
      titulo &&
      (typeof titulo !== "string" || titulo.trim().length > 255 || archivos.length !== 1)
    ) {
      return fallo(res, "DATOS_INVALIDOS", {
        mensaje: "El título requiere un único archivo y hasta 255 caracteres",
      })
    }

    if (!archivos.length) {
      return fallo(res, "SIN_ARCHIVO")
    }

    if (archivos.length > maximo) {
      return fallo(res, "DATOS_INVALIDOS", {
        mensaje: `Se admiten hasta ${maximo} archivos por petición`,
      })
    }

    if (archivos.some((archivo) => archivo.truncated)) {
      return fallo(res, "ARCHIVO_MUY_GRANDE")
    }

    req.archivos = archivos
    next()
  }

  return [procesarCarga, validarArchivos]
}

module.exports = recibirArchivos
