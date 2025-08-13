import { DataSource } from "typeorm";
import { Tarea } from "../models/tareaModels";

export const AppDataSource = new DataSource({
  type: "mysql",
  host: "localhost",
  port: 3306,
  username: "root",
  password: "151211",
  database: "pruebatecnica",
  logging: true,
  entities: [Tarea],
  synchronize: false,
});
