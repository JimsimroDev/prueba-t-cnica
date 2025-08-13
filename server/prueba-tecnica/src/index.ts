import app from "./app";
import { AppDataSource } from "./db/conexion";

async function main() {
  try {
    await AppDataSource.initialize();
    console.log("conexión éxitosa");
    app.listen(3000, () => {
      console.log("Servidor corriendo en el puerto 3000");
    });
  } catch (error) {
    if (error instanceof Error) {
      console.error("Error al iniciar la aplicación:", error.message);
    }
  }
}
main();
