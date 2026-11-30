const router = require("express").Router();
const { ADMIN, AGENTE } = require("../../config/roles")
const permitir = require("../../middlewares/permitir")
const controller = require("./visitas.controller")

router.use(permitir(ADMIN, AGENTE))

router.get("/", controller.listar)
router.get("/clientes", controller.listarClientes)
router.get("/calendario", controller.calendario)
router.get("/:id", controller.consultar)

router.post("/clientes", controller.crearCliente)
router.post("/", controller.programar)
router.put("/:id", controller.modificar)
router.patch("/:id/cancelar", controller.cancelar)

module.exports = router
