const { fallo } = require("../utils/res")

function cargarEntidadArchivos(idSchema, buscarPorId) {
  return async (req, res, next) => {
    try {
      const id = idSchema.parse(req.params.id)
      const entidad = await buscarPorId(req.usuario, id)

      if (!entidad) return fallo(res, "NO_ENCONTRADO")

      req.entidadArchivos = entidad
      next()
    } catch (error) {
      next(error)
    }
  }
}

module.exports = cargarEntidadArchivos
