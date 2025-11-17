from model.analisis_comparativo import lanzar_desafio_super_arboles
from view.interfaz_usuario import mostrar_bienvenida_super_arboles, mostrar_resultado_super_arboles

class ControladorProyecto:
    """
    Controlador principal del proyecto "Super Árboles Bros".

    Esta clase coordina la comunicación entre el Modelo (cálculos y análisis),
    la Vista (interfaz con el usuario) y el flujo general de ejecución.
    Sigue el patrón de diseño MVC solicitado en el proyecto final.
    """    
    
    def ejecutar_proyecto_completo(self):
        # Vista: mensaje inicial para el usuario
        mostrar_bienvenida_super_arboles()
        # Modelo: ejecución del análisis y las pruebas del proyecto
        lanzar_desafio_super_arboles()
        # Vista: mostrar conclusiones, resumen gráfico o evaluación final
        mostrar_resultado_super_arboles()