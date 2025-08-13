"use strict";
var __awaiter = (this && this.__awaiter) || function (thisArg, _arguments, P, generator) {
    function adopt(value) { return value instanceof P ? value : new P(function (resolve) { resolve(value); }); }
    return new (P || (P = Promise))(function (resolve, reject) {
        function fulfilled(value) { try { step(generator.next(value)); } catch (e) { reject(e); } }
        function rejected(value) { try { step(generator["throw"](value)); } catch (e) { reject(e); } }
        function step(result) { result.done ? resolve(result.value) : adopt(result.value).then(fulfilled, rejected); }
        step((generator = generator.apply(thisArg, _arguments || [])).next());
    });
};
Object.defineProperty(exports, "__esModule", { value: true });
class EstudianteController {
    constructor() { }
    consultar(_req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            try {
                const respuesta = yield Estudiante.find();
                res.status(200).json(respuesta);
            }
            catch (error) {
                if (error instanceof Error)
                    res.status(500).send(error.message);
            }
        });
    }
    consultarDetalle(_req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            const { id } = _req.params;
            try {
                const estudiante = yield Estudiante.findOneBy({
                    id: Number(id),
                });
                res.status(200).json(estudiante);
            }
            catch (error) {
                if (error instanceof Error)
                    res.status(500).send(error.message);
            }
        });
    }
    ingresar(_req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            try {
                const registro = yield Estudiante.save(_req.body);
                res.status(201).json(registro);
            }
            catch (error) {
                if (error instanceof Error)
                    res.status(500).send(error.message);
            }
        });
    }
    editar(_req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            const { id } = _req.params;
            try {
                const estudiante = yield Estudiante.findOneBy({
                    id: Number(id),
                });
                if (!estudiante) {
                    throw new Error("Estudiante no encontrado");
                }
                yield Estudiante.update({ id: Number(id) }, _req.body);
                res.status(200).json({ message: "Estudiante actualizado" });
            }
            catch (error) {
                if (error instanceof Error)
                    res.status(500).send(error.message);
            }
        });
    }
    eliminar(_req, res) {
        return __awaiter(this, void 0, void 0, function* () {
            const { id } = _req.params;
            try {
                const estudiante = yield Estudiante.findOneBy({
                    id: Number(id),
                });
                if (!estudiante) {
                    throw new Error("Estudiante no encontrado");
                }
                yield Estudiante.delete({ id: Number(id) });
                res.status(204);
            }
            catch (error) {
                if (error instanceof Error)
                    res.status(500).send(error.message);
            }
        });
    }
}
exports.default = new EstudianteController();
