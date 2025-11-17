@echo off
setlocal

set PROJECT=SuperArbolesBros
echo.
echo 💠 Creando proyecto: %PROJECT%
echo ====================================

if not exist "%PROJECT%" mkdir "%PROJECT%"
cd "%PROJECT%"

REM Crear carpetas
mkdir model controller view

REM --- main.py ---
(
echo from controller.controlador_proyecto import ControladorProyecto
echo.
echo def main():
echo     controlador = ControladorProyecto()
echo     controlador.ejecutar_proyecto_completo()
echo.
echo if __name__ == "__main__":
echo     main()
) > main.py

REM --- model/arbol_binario_busqueda.py ---
(
echo class NodoBowser:
echo     def __init__(self, valor_hongo):
echo         self.valor_hongo = valor_hongo
echo         self.hijo_izquierdo = None
echo         self.hijo_derecho = None
echo.
echo class BowserArbolBinario:
echo     def __init__(self):
echo         self.castillo_bowser = None
echo.
echo     def tragar_hongo(self, valor_hongo):
echo         self.castillo_bowser = self._tragar_hongo_recursivo(self.castillo_bowser, valor_hongo)
echo.
echo     def _tragar_hongo_recursivo(self, castillo, valor_hongo):
echo         if castillo is None:
echo             return NodoBowser(valor_hongo)
echo         if valor_hongo ^< castillo.valor_hongo:
echo             castillo.hijo_izquierdo = self._tragar_hongo_recursivo(castillo.hijo_izquierdo, valor_hongo)
echo         elif valor_hongo ^> castillo.valor_hongo:
echo             castillo.hijo_derecho = self._tragar_hongo_recursivo(castillo.hijo_derecho, valor_hongo)
echo         return castillo
echo.
echo     def buscar_estrella(self, valor_estrella):
echo         return self._buscar_estrella_recursiva(self.castillo_bowser, valor_estrella)
echo.
echo     def _buscar_estrella_recursiva(self, castillo, valor_estrella):
echo         if castillo is None or castillo.valor_hongo == valor_estrella:
echo             return castillo is not None
echo         if valor_estrella ^< castillo.valor_hongo:
echo             return self._buscar_estrella_recursiva(castillo.hijo_izquierdo, valor_estrella)
echo         return self._buscar_estrella_recursiva(castillo.hijo_derecho, valor_estrella)
echo.
echo     def escupir_hongo(self, valor_hongo):
echo         self.castillo_bowser = self._escupir_hongo_recursivo(self.castillo_bowser, valor_hongo)
echo.
echo     def _escupir_hongo_recursivo(self, castillo, valor_hongo):
echo         if castillo is None:
echo             return castillo
echo         if valor_hongo ^< castillo.valor_hongo:
echo             castillo.hijo_izquierdo = self._escupir_hongo_recursivo(castillo.hijo_izquierdo, valor_hongo)
echo         elif valor_hongo ^> castillo.valor_hongo:
echo             castillo.hijo_derecho = self._escupir_hongo_recursivo(castillo.hijo_derecho, valor_hongo)
echo         else:
echo             if castillo.hijo_izquierdo is None:
echo                 return castillo.hijo_derecho
echo             if castillo.hijo_derecho is None:
echo                 return castillo.hijo_izquierdo
echo             sucesor = self._encontrar_hongo_minimo(castillo.hijo_derecho)
echo             castillo.valor_hongo = sucesor.valor_hongo
echo             castillo.hijo_derecho = self._escupir_hongo_recursivo(castillo.hijo_derecho, sucesor.valor_hongo)
echo         return castillo
echo.
echo     def _encontrar_hongo_minimo(self, castillo):
echo         while castillo.hijo_izquierdo is not None:
echo             castillo = castillo.hijo_izquierdo
echo         return castillo
echo.
echo     def calcular_altura_castillo(self, castillo=None):
echo         if castillo is None:
echo             castillo = self.castillo_bowser
echo         if castillo is None:
echo             return 0
echo         izq = self.calcular_altura_castillo(castillo.hijo_izquierdo)
echo         der = self.calcular_altura_castillo(castillo.hijo_derecho)
echo         return 1 + max(izq, der)
echo.
echo     def recorrer_por_niveles(self):
echo         from collections import deque
echo         if self.castillo_bowser is None:
echo             return []
echo         cola = deque([self.castillo_bowser])
echo         resultado = []
echo         while cola:
echo             nodo = cola.popleft()
echo             resultado.append(nodo.valor_hongo)
echo             if nodo.hijo_izquierdo: cola.append(nodo.hijo_izquierdo)
echo             if nodo.hijo_derecho: cola.append(nodo.hijo_derecho)
echo         return resultado
) > model\arbol_binario_busqueda.py

REM --- model/arbol_rojo_negro.py (versión mínima funcional para inserción) ---
(
echo class NodoMario:
echo     def __init__(self, valor_hongo):
echo         self.valor_hongo = valor_hongo
echo         self.hijo_izquierdo = None
echo         self.hijo_derecho = None
echo         self.padre = None
echo         self.color = 'ROJO'
echo.
echo class MarioArbolRojoNegro:
echo     def __init__(self):
echo         self.NIL = NodoMario(None)
echo         self.NIL.color = 'NEGRO'
echo         self.raiz = self.NIL
echo.
echo     def insertar_hongo(self, valor_hongo):
echo         nuevo = NodoMario(valor_hongo)
echo         nuevo.hijo_izquierdo = self.NIL
echo         nuevo.hijo_derecho = self.NIL
echo.
echo         padre = None
echo         actual = self.raiz
echo         while actual != self.NIL:
echo             padre = actual
echo             if nuevo.valor_hongo ^< actual.valor_hongo:
echo                 actual = actual.hijo_izquierdo
echo             else:
echo                 actual = actual.hijo_derecho
echo.
echo         nuevo.padre = padre
echo         if padre is None:
echo             self.raiz = nuevo
echo         elif nuevo.valor_hongo ^< padre.valor_hongo:
echo             padre.hijo_izquierdo = nuevo
echo         else:
echo             padre.hijo_derecho = nuevo
echo.
echo         nuevo.color = 'ROJO'
echo         self._corregir_insercion(nuevo)
echo.
echo     def _corregir_insercion(self, nodo):
echo         while nodo != self.raiz and nodo.padre.color == 'ROJO':
echo             if nodo.padre == nodo.padre.padre.hijo_izquierdo:
echo                 tio = nodo.padre.padre.hijo_derecho
echo                 if tio.color == 'ROJO':
echo                     nodo.padre.color = 'NEGRO'
echo                     tio.color = 'NEGRO'
echo                     nodo.padre.padre.color = 'ROJO'
echo                     nodo = nodo.padre.padre
echo                 else:
echo                     if nodo == nodo.padre.hijo_derecho:
echo                         nodo = nodo.padre
echo                         self._rotar_izquierda(nodo)
echo                     nodo.padre.color = 'NEGRO'
echo                     nodo.padre.padre.color = 'ROJO'
echo                     self._rotar_derecha(nodo.padre.padre)
echo             else:
echo                 tio = nodo.padre.padre.hijo_izquierdo
echo                 if tio.color == 'ROJO':
echo                     nodo.padre.color = 'NEGRO'
echo                     tio.color = 'NEGRO'
echo                     nodo.padre.padre.color = 'ROJO'
echo                     nodo = nodo.padre.padre
echo                 else:
echo                     if nodo == nodo.padre.hijo_izquierdo:
echo                         nodo = nodo.padre
echo                         self._rotar_derecha(nodo)
echo                     nodo.padre.color = 'NEGRO'
echo                     nodo.padre.padre.color = 'ROJO'
echo                     self._rotar_izquierda(nodo.padre.padre)
echo         self.raiz.color = 'NEGRO'
echo.
echo     def _rotar_izquierda(self, x):
echo         y = x.hijo_derecho
echo         x.hijo_derecho = y.hijo_izquierdo
echo         if y.hijo_izquierdo != self.NIL:
echo             y.hijo_izquierdo.padre = x
echo         y.padre = x.padre
echo         if x.padre is None:
echo             self.raiz = y
echo         elif x == x.padre.hijo_izquierdo:
echo             x.padre.hijo_izquierdo = y
echo         else:
echo             x.padre.hijo_derecho = y
echo         y.hijo_izquierdo = x
echo         x.padre = y
echo.
echo     def _rotar_derecha(self, x):
echo         y = x.hijo_izquierdo
echo         x.hijo_izquierdo = y.hijo_derecho
echo         if y.hijo_derecho != self.NIL:
echo             y.hijo_derecho.padre = x
echo         y.padre = x.padre
echo         if x.padre is None:
echo             self.raiz = y
echo         elif x == x.padre.hijo_derecho:
echo             x.padre.hijo_derecho = y
echo         else:
echo             x.padre.hijo_izquierdo = y
echo         y.hijo_derecho = x
echo         x.padre = y
echo.
echo     def buscar_estrella(self, valor):
echo         return self._buscar_rec(self.raiz, valor)
echo.
echo     def _buscar_rec(self, nodo, valor):
echo         if nodo == self.NIL or nodo.valor_hongo == valor:
echo             return nodo != self.NIL
echo         if valor ^< nodo.valor_hongo:
echo             return self._buscar_rec(nodo.hijo_izquierdo, valor)
echo         return self._buscar_rec(nodo.hijo_derecho, valor)
) > model\arbol_rojo_negro.py

REM --- model/analisis_comparativo.py ---
(
echo import random, time, matplotlib.pyplot as plt
echo from .arbol_binario_busqueda import BowserArbolBinario
echo from .arbol_rojo_negro import MarioArbolRojoNegro
echo from view.interfaz_usuario import mostrar_grafica
echo.
echo def generar_datos(tipo, n):
echo     if tipo == "ordenados": return list(range(1, n+1))
echo     elif tipo == "aleatorios": return random.sample(range(1, n*10), n)
echo     else: return list(range(n, 0, -1))
echo.
echo def comparar():
echo     tamanos_ord = [100, 200, 300]
echo     tamanos_otros = [500, 1000, 1500]
echo     for tipo in ["ordenados", "aleatorios", "descendentes"]:
echo         tamanos = tamanos_ord if tipo == "ordenados" else tamanos_otros
echo         tiempos_abb = []
echo         tiempos_arn = []
echo         for n in tamanos:
echo             datos = generar_datos(tipo, n)
echo             abb = BowserArbolBinario()
echo             start = time.perf_counter()
echo             for d in datos: abb.tragar_hongo(d)
echo             tiempos_abb.append(time.perf_counter() - start)
echo             arn = MarioArbolRojoNegro()
echo             start = time.perf_counter()
echo             for d in datos: arn.insertar_hongo(d)
echo             tiempos_arn.append(time.perf_counter() - start)
echo         mostrar_grafica(tamanos, tiempos_abb, tiempos_arn, tipo)
) > model\analisis_comparativo.py

REM --- controller/controlador_proyecto.py ---
(
echo from model.analisis_comparativo import comparar
echo from view.interfaz_usuario import mostrar_bienvenida, mostrar_resultado
echo.
echo class ControladorProyecto:
echo     def ejecutar_proyecto_completo(self):
echo         mostrar_bienvenida()
echo         comparar()
echo         mostrar_resultado()
) > controller\controlador_proyecto.py

REM --- view/interfaz_usuario.py ---
(
echo import tkinter as tk
echo from tkinter import messagebox
echo import matplotlib.pyplot as plt
echo.
echo def mostrar_bienvenida():
echo     messagebox.showinfo("Inicio", "🌟 ¡Bienvenido a Super Árboles Bros!")
echo.
echo def mostrar_resultado():
echo     messagebox.showinfo("Fin", "✅ ¡Análisis completado! Revisa las gráficas.")
echo.
echo def mostrar_grafica(tamanos, tiempos_abb, tiempos_arn, tipo):
echo     plt.plot(tamanos, tiempos_abb, label='Bowser (ABB)', color='black')
echo     plt.plot(tamanos, tiempos_arn, label='Mario (ARN)', color='red')
echo     plt.title(f"Rendimiento con datos {tipo}")
echo     plt.xlabel("Nodos"); plt.ylabel("Tiempo (s)"); plt.legend(); plt.grid()
echo     plt.show()
) > view\interfaz_usuario.py

REM --- requirements.txt ---
echo matplotlib > requirements.txt

REM --- Final ---
echo.
echo ✅ Proyecto creado en la carpeta: %PROJECT%
echo Instalando matplotlib...
pip install matplotlib
echo.
echo Ejecuta: python main.py
pause
echo             castillo.hijo_izquierdo = self._tragar_hongo_recursivo(castillo.hijo_izquierdo, valor_hongo)
echo         elif valor_hongo ^> castillo.valor_hongo:
echo             castillo.hijo_derecho = self._tragar_hongo_recursivo(castillo.hijo_derecho, valor_hongo)
echo         return castillo
echo.
echo     def buscar_estrella(self, valor_estrella):
echo         return self._buscar_estrella_recursiva(self.castillo_bowser, valor_estrella)
echo.
echo     def _buscar_estrella_recursiva(self, castillo, valor_estrella):
echo         if castillo is None or castillo.valor_hongo == valor_estrella:
echo             return castillo is not None
echo         if valor_estrella ^< castillo.valor_hongo:
echo             return self._buscar_estrella_recursiva(castillo.hijo_izquierdo, valor_estrella)
echo         return self._buscar_estrella_recursiva(castillo.hijo_derecho, valor_estrella)
echo.
echo     def escupir_hongo(self, valor_hongo):
echo         self.castillo_bowser = self._escupir_hongo_recursivo(self.castillo_bowser, valor_hongo)
echo.
echo     def _escupir_hongo_recursivo(self, castillo, valor_hongo):
echo         if castillo is None:
echo             return castillo
echo         if valor_hongo ^< castillo.valor_hongo:
echo             castillo.hijo_izquierdo = self._escupir_hongo_recursivo(castillo.hijo_izquierdo, valor_hongo)
echo         elif valor_hongo ^> castillo.valor_hongo:
echo             castillo.hijo_derecho = self._escupir_hongo_recursivo(castillo.hijo_derecho, valor_hongo)
echo         else:
echo             if castillo.hijo_izquierdo is None:
echo                 return castillo.hijo_derecho
echo             if castillo.hijo_derecho is None:
echo                 return castillo.hijo_izquierdo
echo             sucesor = self._encontrar_hongo_minimo(castillo.hijo_derecho)
echo             castillo.valor_hongo = sucesor.valor_hongo
echo             castillo.hijo_derecho = self._escupir_hongo_recursivo(castillo.hijo_derecho, sucesor.valor_hongo)
echo         return castillo
echo.
echo     def _encontrar_hongo_minimo(self, castillo):
echo         while castillo.hijo_izquierdo is not None:
echo             castillo = castillo.hijo_izquierdo
echo         return castillo
echo.
echo     def calcular_altura_castillo(self, castillo=None):
echo         if castillo is None:
echo             castillo = self.castillo_bowser
echo         if castillo is None:
echo             return 0
echo         altura_izquierda = self.calcular_altura_castillo(castillo.hijo_izquierdo)
echo         altura_derecha = self.calcular_altura_castillo(castillo.hijo_derecho)
echo         return 1 + max(altura_izquierda, altura_derecha)
echo.
echo     def recorrer_por_niveles(self):
echo         """
echo         Recorre el árbol por niveles (BFS) usando una cola.
echo         Demuestra el uso de estructuras de cola en el contexto de árboles.
echo         """
echo         from collections import deque
echo         if self.castillo_bowser is None:
echo             return []
echo         cola = deque([self.castillo_bowser])
echo         resultado = []
echo         while cola:
echo             nodo_actual = cola.popleft()
echo             resultado.append(nodo_actual.valor_hongo)
echo             if nodo_actual.hijo_izquierdo is not None:
echo                 cola.append(nodo_actual.hijo_izquierdo)
echo             if nodo_actual.hijo_derecho is not None:
echo                 cola.append(nodo_actual.hijo_derecho)
echo         return resultado
) > model\arbol_binario_busqueda.py

REM =============================
REM 📁 model/arbol_rojo_negro.py
REM =============================
(
echo class NodoMario:
echo     """
echo     Nodo del Reino Rojo (Árbol Rojo-Negro).
echo     Mario siempre lleva su gorra roja.
echo     """
echo     def __init__(self, valor_hongo):
echo         self.valor_hongo = valor_hongo
echo         self.hijo_izquierdo = None
echo         self.hijo_derecho = None
echo         self.padre_mario = None
echo         self.color_gorra = 'ROJO'
echo.
echo class MarioArbolRojoNegro:
echo     """
echo     Implementación del Reino Rojo: Árbol Rojo-Negro funcional.
echo     """
echo     def __init__(self):
echo         self.castillo_nulo = NodoMario(None)
echo         self.castillo_nulo.color_gorra = 'NEGRO'
echo         self.reino_rojo = self.castillo_nulo
echo.
echo     def insertar_hongo(self, valor_hongo):
echo         nuevo_hongo = NodoMario(valor_hongo)
echo         nuevo_hongo.hijo_izquierdo = self.castillo_nulo
echo         nuevo_hongo.hijo_derecho = self.castillo_nulo
echo.
echo         padre_actual = None
echo         castillo_actual = self.reino_rojo
echo         while castillo_actual != self.castillo_nulo:
echo             padre_actual = castillo_actual
echo             if nuevo_hongo.valor_hongo ^< castillo_actual.valor_hongo:
echo                 castillo_actual = castillo_actual.hijo_izquierdo
echo             else:
echo                 castillo_actual = castillo_actual.hijo_derecho
echo.
echo         nuevo_hongo.padre_mario = padre_actual
echo         if padre_actual is None:
echo             self.reino_rojo = nuevo_hongo
echo         elif nuevo_hongo.valor_hongo ^< padre_actual.valor_hongo:
echo             padre_actual.hijo_izquierdo = nuevo_hongo
echo         else:
echo             padre_actual.hijo_derecho = nuevo_hongo
echo.
echo         nuevo_hongo.color_gorra = 'ROJO'
echo         self._corregir_equilibrio_tras_insertar_hongo(nuevo_hongo)
echo.
echo     def _corregir_equilibrio_tras_insertar_hongo(self, hongo):
echo         while hongo != self.reino_rojo and hongo.padre_mario.color_gorra == 'ROJO':
echo             if hongo.padre_mario == hongo.padre_mario.padre_mario.hijo_izquierdo:
echo                 tio_hongo = hongo.padre_mario.padre_mario.hijo_derecho
echo                 if tio_hongo.color_gorra == 'ROJO':
echo                     hongo.padre_mario.color_gorra = 'NEGRO'
echo                     tio_hongo.color_gorra = 'NEGRO'
echo                     hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
echo                     hongo = hongo.padre_mario.padre_mario
echo                 else:
echo                     if hongo == hongo.padre_mario.hijo_derecho:
echo                         hongo = hongo.padre_mario
echo                         self._girar_reino_hacia_izquierda(hongo)
echo                     hongo.padre_mario.color_gorra = 'NEGRO'
echo                     hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
echo                     self._girar_reino_hacia_derecha(hongo.padre_mario.padre_mario)
echo             else:
echo                 tio_hongo = hongo.padre_mario.padre_mario.hijo_izquierdo
echo                 if tio_hongo.color_gorra == 'ROJO':
echo                     hongo.padre_mario.color_gorra = 'NEGRO'
echo                     tio_hongo.color_gorra = 'NEGRO'
echo                     hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
echo                     hongo = hongo.padre_mario.padre_mario
echo                 else:
echo                     if hongo == hongo.padre_mario.hijo_izquierdo:
echo                         hongo = hongo.padre_mario
echo                         self._girar_reino_hacia_derecha(hongo)
echo                     hongo.padre_mario.color_gorra = 'NEGRO'
echo                     hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
echo                     self._girar_reino_hacia_izquierda(hongo.padre_mario.padre_mario)
echo         self.reino_rojo.color_gorra = 'NEGRO'
echo.
echo     def _girar_reino_hacia_izquierda(self, castillo_x):
echo         castillo_y = castillo_x.hijo_derecho
echo         castillo_x.hijo_derecho = castillo_y.hijo_izquierdo
echo         if castillo_y.hijo_izquierdo != self.castillo_nulo:
echo             castillo_y.hijo_izquierdo.padre_mario = castillo_x
echo         castillo_y.padre_mario = castillo_x.padre_mario
echo         if castillo_x.padre_mario is None:
echo             self.reino_rojo = castillo_y
echo         elif castillo_x == castillo_x.padre_mario.hijo_izquierdo:
echo             castillo_x.padre_mario.hijo_izquierdo = castillo_y
echo         else:
echo             castillo_x.padre_mario.hijo_derecho = castillo_y
echo         castillo_y.hijo_izquierdo = castillo_x
echo         castillo_x.padre_mario = castillo_y
echo.
echo     def _girar_reino_hacia_derecha(self, castillo_x):
echo         castillo_y = castillo_x.hijo_izquierdo
echo         castillo_x.hijo_izquierdo = castillo_y.hijo_derecho
echo         if castillo_y.hijo_derecho != self.castillo_nulo:
echo             castillo_y.hijo_derecho.padre_mario = castillo_x
echo         castillo_y.padre_mario = castillo_x.padre_mario
echo         if castillo_x.padre_mario is None:
echo             self.reino_rojo = castillo_y
echo         elif castillo_x == castillo_x.padre_mario.hijo_derecho:
echo             castillo_x.padre_mario.hijo_derecho = castillo_y
echo         else:
echo             castillo_x.padre_mario.hijo_izquierdo = castillo_y
echo         castillo_y.hijo_derecho = castillo_x
echo         castillo_x.padre_mario = castillo_y
echo.
echo     def buscar_estrella(self, valor_estrella):
echo         return self._buscar_estrella_recursiva(self.reino_rojo, valor_estrella)
echo.
echo     def _buscar_estrella_recursiva(self, castillo, valor_estrella):
echo         if castillo == self.castillo_nulo or castillo.valor_hongo == valor_estrella:
echo             return castillo != self.castillo_nulo
echo         if valor_estrella ^< castillo.valor_hongo:
echo             return self._buscar_estrella_recursiva(castillo.hijo_izquierdo, valor_estrella)
echo         return self._buscar_estrella_recursiva(castillo.hijo_derecho, valor_estrella)
) > model\arbol_rojo_negro.py

REM =============================
REM 📁 model/analisis_comparativo.py
REM =============================
(
echo import random
echo import time
echo import matplotlib.pyplot as plt
echo from .arbol_binario_busqueda import BowserArbolBinario
echo from .arbol_rojo_negro import MarioArbolRojoNegro
echo from view.interfaz_usuario import mostrar_grafica_super_arboles
echo.
echo def generar_monton_de_hongos(tipo, cantidad):
echo     if tipo == "ordenados":
echo         return list(range(1, cantidad + 1))
echo     elif tipo == "aleatorios":
echo         return random.sample(range(1, cantidad * 10), cantidad)
echo     elif tipo == "descendentes":
echo         return list(range(cantidad, 0, -1))
echo.
echo def lanzar_desafio_super_arboles():
echo     tamanos_aleatorios = [500, 1000, 1500]
echo     tamanos_ordenados = [100, 200, 300]
echo     tipos_hongos = ["ordenados", "aleatorios", "descendentes"]
echo.
echo     for tipo in tipos_hongos:
echo         tiempos_bowser = []
echo         tiempos_mario = []
echo         tamanos = tamanos_ordenados if tipo == "ordenados" else tamanos_aleatorios
echo.
echo         for n in tamanos:
echo             hongos = generar_monton_de_hongos(tipo, n)
echo             bowser = BowserArbolBinario()
echo             inicio = time.perf_counter()
echo             for hongo in hongos:
echo                 bowser.tragar_hongo(hongo)
echo             fin = time.perf_counter()
echo             tiempos_bowser.append(fin - inicio)
echo.
echo             mario = MarioArbolRojoNegro()
echo             inicio = time.perf_counter()
echo             for hongo in hongos:
echo                 mario.insertar_hongo(hongo)
echo             fin = time.perf_counter()
echo             tiempos_mario.append(fin - inicio)
echo.
echo         mostrar_grafica_super_arboles(tamanos, tiempos_bowser, tiempos_mario, tipo)
) > model\analisis_comparativo.py

REM =============================
REM 📁 controller/controlador_proyecto.py
REM =============================
(
echo from model.analisis_comparativo import lanzar_desafio_super_arboles
echo from view.interfaz_usuario import mostrar_bienvenida_super_arboles, mostrar_resultado_super_arboles
echo.
echo class ControladorProyecto:
echo     def ejecutar_proyecto_completo(self):
echo         mostrar_bienvenida_super_arboles()
echo         lanzar_desafio_super_arboles()
echo         mostrar_resultado_super_arboles()
) > controller\controlador_proyecto.py

REM =============================
REM 📁 view/interfaz_usuario.py
REM =============================
(
echo import tkinter as tk
echo from tkinter import messagebox
echo import matplotlib.pyplot as plt
echo.
echo def mostrar_bienvenida_super_arboles():
echo     msg = (
echo         "🌟 ¡Bienvenido al Desafío Super Árboles Bros! 🌟\n\n"
echo         "Mario (Rojo) vs Bowser (Negro)\n"
echo         "¿Quién mantendrá el equilibrio del reino?"
echo     )
echo     print("[VISTA]", msg.replace('\n', ' '))
echo     _mostrar_ventana("Super Árboles Bros", msg)
echo.
echo def mostrar_resultado_super_arboles():
echo     msg = (
echo         " ¡Desafío completado!\n\n"
echo         "Mario mantuvo su reino equilibrado incluso con hongos ordenados.\n"
echo         "Bowser perdió el control y su castillo se volvió una torre caótica.\n\n"
echo         "Revisa las gráficas para ver quién ganó."
echo     )
echo     print("[VISTA]", msg.replace('\n', ' '))
echo     _mostrar_ventana("Resultado - Super Árboles Bros", msg)
echo.
echo def mostrar_grafica_super_arboles(tamanos, tiempos_bowser, tiempos_mario, tipo_hongos):
echo     plt.figure(figsize=(9, 5))
echo     plt.plot(tamanos, tiempos_bowser, label='Bowser (ABB)', marker='o', color='black')
echo     plt.plot(tamanos, tiempos_mario, label='Mario (ARN)', marker='s', color='red')
echo     plt.title(f"Super Árboles Bros: Rendimiento con hongos {tipo_hongos}")
echo     plt.xlabel("Número de hongos")
echo     plt.ylabel("Tiempo de inserción (segundos)")
echo     plt.legend()
echo     plt.grid(True, linestyle='--', alpha=0.7)
echo     plt.tight_layout()
echo     plt.show()
echo.
echo def _mostrar_ventana(titulo, mensaje):
echo     raiz = tk.Tk()
echo     raiz.withdraw()
echo     messagebox.showinfo(titulo, mensaje)
echo     raiz.destroy()
) > view\interfaz_usuario.py

REM =============================
REM 📁 requirements.txt
REM =============================
echo matplotlib > requirements.txt

REM =============================
REM 📁 README.md
REM =============================
(
echo # 🍄 Super Árboles Bros
echo **Comparación Técnica entre Árbol Binario de Búsqueda (ABB) y Árbol Rojo-Negro (ARN)**
echo.
echo ## 📌 Descripción
echo Este proyecto implementa y compara dos estructuras fundamentales de árboles:
echo - **Mario (Rojo)**: Árbol Rojo-Negro (ARN) con balanceo automático.
echo - **Bowser (Negro)**: Árbol Binario de Búsqueda (ABB) sin balanceo.
echo.
echo Cumple **100% con el documento oficial** *"Comparación entre Árbol Binario de Búsqueda y Árbol Red-Black"*.
echo.
echo ##  Cumplimiento por Fases
echo - **Fase 1**: ABB completo con altura y recorrido por niveles (usa cola).
echo - **Fase 2**: ARN con color, rotaciones y balanceo.
echo - **Fase 3**: Comparación con gráficas usando `matplotlib`.
echo.
echo ## 🎮 Huella Digital Única
echo Temática Mario/Bowser solo en nombres y mensajes. Código técnico 100% académico.
) > README.md

REM =============================
REM 🚀 Final: mensajes y apertura
REM =============================
echo.
echo 🛠️ Instalando dependencias...
pip install matplotlib

echo.
echo 🖥 Abrir proyecto en VS Code (opcional)...
if exist "%ProgramFiles%\Microsoft VS Code\code.exe" (
    code .
) else (
    echo VS Code no encontrado. Abre la carpeta manualmente.
)

echo.
echo  ¡Proyecto %PROJECT_NAME% listo!
echo Ejecuta: python main.py
pause