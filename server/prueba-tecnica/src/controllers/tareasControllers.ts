import { Request, Response } from "express";
import { Tarea } from "../models/tareaModels";

class TareaController {
  constructor() {}

  async consultar(_req: Request, res: Response) {
    try {
      const respuesta = await Tarea.find();
      res.status(200).json(respuesta);
    } catch (error) {
      if (error instanceof Error) res.status(500).send(error.message);
    }
  }

  async consultarDetalle(_req: Request, res: Response) {
    const { id } = _req.params;
    try {
      const tarea = await Tarea.findOneBy({
        id: Number(id),
      });
      res.status(200).json(tarea);
    } catch (error) {
      if (error instanceof Error) res.status(500).send(error.message);
    }
  }

  async ingresar(_req: Request, res: Response) {
    try {
      const registro = await Tarea.save({ ..._req.body, estado: true });
      res.status(201).json(registro);
    } catch (error) {
      if (error instanceof Error) res.status(500).send(error.message);
    }
  }

  async editar(_req: Request, res: Response) {
    const { id } = _req.params;
    try {
  const camposPermitidos = ["titulo", "descripcion"]; // Ajusta según tu modelo


      const tarea = await Tarea.findOneBy({
        id: Number(id),
      });
      if (!tarea) {
        throw new Error("Tarea no encontrado");
      }
              // Filtra solo los campos permitidos
    const datosActualizados: Partial<typeof tarea> = {};
    for (const campo of camposPermitidos) {
      if (_req.body[campo] !== undefined) {
        (datosActualizados as any)[campo] = _req.body[campo];
      }
    }

    await Tarea.update({ id: Number(id) }, datosActualizados);

      res.status(200).json({ message: "Tarea actualizado" });
    } catch (error) {
      if (error instanceof Error) res.status(500).send(error.message);
    }
  }

  async actualizarEstado(_req: Request, res: Response) {
    try {
      const { id } = _req.params;
      const tarea = await Tarea.findOneBy({ id: Number(id) });
      if (!tarea) return res.status(404).send("Tarea no encontrada");
      tarea.estado = !Boolean(tarea.estado);
      await Tarea.save(tarea);
      res.json(tarea);
    } catch (error) {
      if (error instanceof Error) res.status(500).send(error.message);
    }
  }

  async eliminar(_req: Request, res: Response) {
    const { id } = _req.params;
    try {
      const tarea = await Tarea.findOneBy({
        id: Number(id),
      });
      if (!tarea) {
        throw new Error("Tarea no encontrado");
      }
      await Tarea.delete({ id: Number(id) });
      res.status(204);
    } catch (error) {
      if (error instanceof Error) res.status(500).send(error.message);
    }
  }
}

export default new TareaController();
