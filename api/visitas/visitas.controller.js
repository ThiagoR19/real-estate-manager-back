const service = require("./visitas.service")
const { exito, fallo } = require("../../utils/res")
const {
  idVisitaSchema,
  programarVisitaSchema,
  modificarVisitaSchema,
  cancelarVisitaSchema,
  crearClienteSchema,
  visitasQuerySchema,
  calendarioQuerySchema,
} = require("./visitas.schema")

async function calendario(req, res, next) {
  const filtros = calendarioQuerySchema.parse(req.query)

  try {
    return exito(res, await service.listarPeriodo(req.usuario.idInmobi, filtros))
  }
  catch (error) {
    return next(error)
  }
}

async function listar(req, res, next) {
  const filtros = visitasQuerySchema.parse(req.query)

  try {
    const resultado = await service.listar(req.usuario.idInmobi, filtros)
    return exito(res, resultado.items, { paginacion: resultado.paginacion })
  }
  catch (error) {
    return next(error)
  }
}

async function listarClientes(req, res, next) {
  try {
    return exito(res, await service.listarClientes(req.usuario.idInmobi))
  } catch (error) { return next(error) }
}

async function crearCliente(req, res, next) {
  const cuerpo = crearClienteSchema.parse(req.body)
  try {
    return exito(res, await service.crearCliente(req.usuario.idInmobi, cuerpo), { http: 201 })
  } catch (error) { return next(error) }
}

async function consultar(req, res, next) {
  const { id } = idVisitaSchema.parse(req.params)

  try {
    const visita = await service.buscarPorId(req.usuario.idInmobi, id)
    if (!visita) {
      return fallo(res, "NO_ENCONTRADO", { mensaje: "La visita no existe" })
    }
    return exito(res, visita)
  }
  catch (error) {
    return next(error)
  }
}

async function programar(req, res, next) {
  const cuerpo = programarVisitaSchema.parse(req.body)

  try {
    const resultado = await service.programar(req.usuario, cuerpo)
    if (resultado.error) {
      return fallo(res, resultado.error, { mensaje: resultado.mensaje })
    }
    return exito(res, resultado.visita, { http: 201 })
  }
  catch (error) {
    return next(error)
  }
}

async function modificar(req, res, next) {
  const { id } = idVisitaSchema.parse(req.params)
  const cuerpo = modificarVisitaSchema.parse(req.body)

  try {
    const resultado = await service.modificar(req.usuario, id, cuerpo)
    if (resultado.error) {
      return fallo(res, resultado.error, { mensaje: resultado.mensaje })
    }
    return exito(res, resultado.visita)
  }
  catch (error) {
    return next(error)
  }
}

async function cancelar(req, res, next) {
  const { id } = idVisitaSchema.parse(req.params)
  const { motivo } = cancelarVisitaSchema.parse(req.body)

  try {
    const resultado = await service.cancelar(req.usuario, id, motivo)
    if (resultado.error) {
      return fallo(res, resultado.error, { mensaje: resultado.mensaje })
    }
    return exito(res, resultado.visita)
  }
  catch (error) {
    return next(error)
  }
}

module.exports = { listar, calendario, listarClientes, crearCliente, consultar, programar, modificar, cancelar }
