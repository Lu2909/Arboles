from controller.controlador_proyecto import ControladorProyecto

def main():
 """
    Punto de entrada principal del programa.

    Crea una instancia del controlador del proyecto y ejecuta el flujo completo.
    Mantiene el código organizado y permite ejecutar el sistema desde consola
    o desde IDEs como VS Code, cumpliendo el patrón MVC.
"""
controlador = ControladorProyecto()
controlador.ejecutar_proyecto_completo()

if __name__ == "__main__":
    main()