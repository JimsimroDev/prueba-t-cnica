import { DataSource } from "typeorm";
import { Tarea } from "../models/tareaModels";

export const AppDataSource = new DataSource({
  type: "mysql",
  host: "localhost",
  port: 3306,
  username: "tu_usuario",
  password: "tu_clave",
  database: "pruebatecnica",
  logging: true,
  entities: [Tarea],
  synchronize: false,
});
