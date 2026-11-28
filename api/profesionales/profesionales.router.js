const router = require("express").Router();
const { ADMIN, AGENTE } = require("../../config/roles")
const permitir = require("../../middlewares/permitir");
const controller = require("./profesionales.controller")

router.use(permitir(ADMIN, AGENTE))

router.get("/profesiones", controller.profesiones)
router.get("/", controller.listar)
router.post("/", controller.crear)
router.put("/:id", controller.actualizar)
router.delete("/:id", controller.eliminar)
router.post("/:id/valoraciones", permitir(AGENTE), controller.valorar)

module.exports = router
