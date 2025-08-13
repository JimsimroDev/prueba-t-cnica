import express from "express";
import cors from "cors";
import morgan from "morgan";
import tareasRouters from "./routes/tareasRouters";

const app = express();

app.use(express.json());
app.use(cors());
app.use(morgan("dev"));

app.use("/tareas", tareasRouters);

export default app;
