"use strict";
var __importDefault = (this && this.__importDefault) || function (mod) {
    return (mod && mod.__esModule) ? mod : { "default": mod };
};
Object.defineProperty(exports, "__esModule", { value: true });
const express_1 = __importDefault(require("express"));
const tareasControllers_1 = __importDefault(require("../controllers/tareasControllers"));
const router = express_1.default.Router();
router.get("/", tareasControllers_1.default.consultar);
router.post("/", tareasControllers_1.default.ingresar);
router
    .route("/:id")
    .get(tareasControllers_1.default.consultarDetalle)
    .put(tareasControllers_1.default.editar)
    .delete(tareasControllers_1.default.eliminar);
exports.default = router;
