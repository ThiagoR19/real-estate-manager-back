const service = require("./perfil.service")
const { enviarImagen } = require("../../utils/archivos")
const { exito, fallo } = require("../../utils/res")
const { crearTokenS } = require("../../utils/token")
const { actualizarPerfilSchema, cambiarContrasenaSchema } = require("./perfil.schema")

async function obtener(req, res, next) {
  try {
    const perfil = await service.obtener(req.usuario.id)
    if (!perfil) {
      return fallo(res, "NO_ENCONTRADO", { mensaje: "El usuario no existe" })
    }
    return exito(res, perfil)
  }
  catch (error) {
    return next(error)
  }
}

async function actualizar(req, res, next) {
  const cambios = actualizarPerfilSchema.parse(req.body)

  try {
    const resultado = await service.actualizar(req.usuario.id, cambios)
    if (resultado.error) {
      return fallo(res, resultado.error, { mensaje: resultado.mensaje, detalles: resultado.detalles })
    }

    const { perfil } = resultado
    const token = crearTokenS(perfil.nombre, perfil.apellido, perfil.idRol, perfil.id, perfil.idInmobiliaria)
    return exito(res, { perfil, token })
  }
  catch (error) {
    return next(error)
  }
}

async function cambiarContrasena(req, res, next) {
  const cuerpo = cambiarContrasenaSchema.parse(req.body)

  try {
    const resultado = await service.cambiarContrasena(req.usuario.id, cuerpo)
    if (resultado.error) {
      return fallo(res, resultado.error, { mensaje: resultado.mensaje, detalles: resultado.detalles })
    }
    return exito(res, null)
  }
  catch (error) {
    return next(error)
  }
}

async function cambiarFoto(req, res) {
  const otrosCampos = Object.keys(req.files || {}).filter((campo) => campo !== "fotoPerfil")
  if (otrosCampos.length || Object.keys(req.body || {}).length) {
    return fallo(res, "DATOS_INVALIDOS", { mensaje: "Solo se admite el archivo fotoPerfil" })
  }
  if (Array.isArray(req.files?.fotoPerfil)) {
    return fallo(res, "DATOS_INVALIDOS", { mensaje: "Solo se admite una foto de perfil por petición" })
  }

  const perfil = await service.cambiarFoto(req.usuario.id, req.files?.fotoPerfil)
  return exito(res, perfil)
}

async function quitarFoto(req, res) {
  const perfil = await service.quitarFoto(req.usuario.id)
  return exito(res, perfil)
}

async function descargarFoto(req, res, next) {
  const nombre = await service.buscarFoto(req.usuario, req.params.nombre)
  return enviarImagen(res, next, service.CARPETA_FOTOS, nombre)
}

module.exports = { obtener, actualizar, cambiarContrasena, cambiarFoto, quitarFoto, descargarFoto }
