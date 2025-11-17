import random
import time
import matplotlib.pyplot as plt
from .arbol_binario_busqueda import BowserArbolBinario
from .arbol_rojo_negro import MarioArbolRojoNegro
from view.interfaz_usuario import mostrar_grafica_super_arboles

def generar_monton_de_hongos(tipo, cantidad):
    """
    Genera conjuntos de datos según el tipo especificado.
    Tipos: 'ordenados', 'aleatorios', 'descendentes'.
    """
    if tipo == "ordenados":
        return list(range(1, cantidad + 1))
    elif tipo == "aleatorios":
        return random.sample(range(1, cantidad * 10), cantidad)
    elif tipo == "descendentes":
        return list(range(cantidad, 0, -1))

def lanzar_desafio_super_arboles():
    """
    Ejecuta pruebas de rendimiento para ambos árboles con tres tipos de datos.
    Para datos ordenados, se usan tamaños pequeños para evitar RecursionError en el ABB.
    """
    # Tamaños seguros para evitar RecursionError en el ABB con datos ordenados
    tamanos_aleatorios = [500, 1000, 1500]
    tamanos_ordenados = [100, 200, 300]  # Más pequeños para datos ordenados

    tipos_hongos = ["ordenados", "aleatorios", "descendentes"]

    for tipo in tipos_hongos:
        tiempos_bowser = []
        tiempos_mario = []

        # Elegir tamaños según el tipo de datos
        tamanos = tamanos_ordenados if tipo == "ordenados" else tamanos_aleatorios

        for n in tamanos:
            hongos = generar_monton_de_hongos(tipo, n)

            # Medir Bowser (ABB)
            bowser = BowserArbolBinario()
            inicio = time.perf_counter()
            for hongo in hongos:
                bowser.tragar_hongo(hongo)
            fin = time.perf_counter()
            tiempos_bowser.append(fin - inicio)

            # Medir Mario (ARN)
            mario = MarioArbolRojoNegro()
            inicio = time.perf_counter()
            for hongo in hongos:
                mario.insertar_hongo(hongo)
            fin = time.perf_counter()
            tiempos_mario.append(fin - inicio)

        mostrar_grafica_super_arboles(tamanos, tiempos_bowser, tiempos_mario, tipo)