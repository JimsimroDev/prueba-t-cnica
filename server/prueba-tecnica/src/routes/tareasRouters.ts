import express from "express";
import estudiantesController from "../controllers/tareasControllers";
import tareasControllers from "../controllers/tareasControllers";

const router = express.Router();

router.get("/", estudiantesController.consultar);

router.post("/", estudiantesController.ingresar);

router
  .route("/:id")
  .get(estudiantesController.consultarDetalle)
  .patch(tareasControllers.actualizarEstado)
  .put(estudiantesController.editar)
  .delete(estudiantesController.eliminar);

export default router;
