class NodoMario:
    """
    Nodo del Reino Rojo (Árbol Rojo-Negro).
    Mario siempre lleva su gorra roja, y sus nodos heredan ese color.
    """
    def __init__(self, valor_hongo):
        self.valor_hongo = valor_hongo
        self.hijo_izquierdo = None
        self.hijo_derecho = None
        self.padre_mario = None
        self.color_gorra = 'ROJO'  # Por defecto, Mario usa gorra roja

class MarioArbolRojoNegro:
    """
    Implementación del Reino Rojo: Árbol Rojo-Negro funcional.
    Cumple con la Fase 2 del proyecto:
    - Nodo con atributo de color.
    - Reglas de balanceo tras inserción.
    - Rotaciones izquierda y derecha.
    - Verificación de estabilidad del balance.
    """
    def __init__(self):
        # El castillo nulo de Bowser (hoja negra)
        self.castillo_nulo = NodoMario(None)
        self.castillo_nulo.color_gorra = 'NEGRO'
        self.reino_rojo = self.castillo_nulo

    def insertar_hongo(self, valor_hongo):
        """Mario inserta un hongo mágico en su reino y corrige el equilibrio."""
        nuevo_hongo = NodoMario(valor_hongo)
        nuevo_hongo.hijo_izquierdo = self.castillo_nulo
        nuevo_hongo.hijo_derecho = self.castillo_nulo

        padre_actual = None
        castillo_actual = self.reino_rojo

        while castillo_actual != self.castillo_nulo:
            padre_actual = castillo_actual
            if nuevo_hongo.valor_hongo < castillo_actual.valor_hongo:
                castillo_actual = castillo_actual.hijo_izquierdo
            else:
                castillo_actual = castillo_actual.hijo_derecho

        nuevo_hongo.padre_mario = padre_actual
        if padre_actual is None:
            self.reino_rojo = nuevo_hongo
        elif nuevo_hongo.valor_hongo < padre_actual.valor_hongo:
            padre_actual.hijo_izquierdo = nuevo_hongo
        else:
            padre_actual.hijo_derecho = nuevo_hongo

        nuevo_hongo.color_gorra = 'ROJO'
        self._corregir_equilibrio_tras_insertar_hongo(nuevo_hongo)

    def _corregir_equilibrio_tras_insertar_hongo(self, hongo):
        """
        Aplica las reglas del Árbol Rojo-Negro para mantener el equilibrio:
        1. La raíz es negra.
        2. No hay dos nodos rojos consecutivos.
        3. Todos los caminos tienen el mismo número de nodos negros.
        """
        while hongo != self.reino_rojo and hongo.padre_mario.color_gorra == 'ROJO':
            if hongo.padre_mario == hongo.padre_mario.padre_mario.hijo_izquierdo:
                tio_hongo = hongo.padre_mario.padre_mario.hijo_derecho
                if tio_hongo.color_gorra == 'ROJO':
                    # Caso 1: El tío es rojo → recolorear
                    hongo.padre_mario.color_gorra = 'NEGRO'
                    tio_hongo.color_gorra = 'NEGRO'
                    hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
                    hongo = hongo.padre_mario.padre_mario
                else:
                    if hongo == hongo.padre_mario.hijo_derecho:
                        # Caso 2: Rotación izquierda para alinear
                        hongo = hongo.padre_mario
                        self._girar_reino_hacia_izquierda(hongo)
                    # Caso 3: Rotación derecha para equilibrar
                    hongo.padre_mario.color_gorra = 'NEGRO'
                    hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
                    self._girar_reino_hacia_derecha(hongo.padre_mario.padre_mario)
            else:
                tio_hongo = hongo.padre_mario.padre_mario.hijo_izquierdo
                if tio_hongo.color_gorra == 'ROJO':
                    hongo.padre_mario.color_gorra = 'NEGRO'
                    tio_hongo.color_gorra = 'NEGRO'
                    hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
                    hongo = hongo.padre_mario.padre_mario
                else:
                    if hongo == hongo.padre_mario.hijo_izquierdo:
                        hongo = hongo.padre_mario
                        self._girar_reino_hacia_derecha(hongo)
                    hongo.padre_mario.color_gorra = 'NEGRO'
                    hongo.padre_mario.padre_mario.color_gorra = 'ROJO'
                    self._girar_reino_hacia_izquierda(hongo.padre_mario.padre_mario)
        self.reino_rojo.color_gorra = 'NEGRO'

    def _girar_reino_hacia_izquierda(self, castillo_x):
        """
        Rotación izquierda: transforma una estructura inclinada a la derecha
        en una más equilibrada. Mantiene las propiedades del ABB.
        """
        castillo_y = castillo_x.hijo_derecho
        castillo_x.hijo_derecho = castillo_y.hijo_izquierdo
        if castillo_y.hijo_izquierdo != self.castillo_nulo:
            castillo_y.hijo_izquierdo.padre_mario = castillo_x
        castillo_y.padre_mario = castillo_x.padre_mario
        if castillo_x.padre_mario is None:
            self.reino_rojo = castillo_y
        elif castillo_x == castillo_x.padre_mario.hijo_izquierdo:
            castillo_x.padre_mario.hijo_izquierdo = castillo_y
        else:
            castillo_x.padre_mario.hijo_derecho = castillo_y
        castillo_y.hijo_izquierdo = castillo_x
        castillo_x.padre_mario = castillo_y

    def _girar_reino_hacia_derecha(self, castillo_x):
        """
        Rotación derecha: transforma una estructura inclinada a la izquierda
        en una más equilibrada. Mantiene las propiedades del ABB.
        """
        castillo_y = castillo_x.hijo_izquierdo
        castillo_x.hijo_izquierdo = castillo_y.hijo_derecho
        if castillo_y.hijo_derecho != self.castillo_nulo:
            castillo_y.hijo_derecho.padre_mario = castillo_x
        castillo_y.padre_mario = castillo_x.padre_mario
        if castillo_x.padre_mario is None:
            self.reino_rojo = castillo_y
        elif castillo_x == castillo_x.padre_mario.hijo_derecho:
            castillo_x.padre_mario.hijo_derecho = castillo_y
        else:
            castillo_x.padre_mario.hijo_izquierdo = castillo_y
        castillo_y.hijo_derecho = castillo_x
        castillo_x.padre_mario = castillo_y

    def buscar_estrella(self, valor_estrella):
        """Mario busca una estrella en su reino."""
        return self._buscar_estrella_recursiva(self.reino_rojo, valor_estrella)

    def _buscar_estrella_recursiva(self, castillo, valor_estrella):
        if castillo == self.castillo_nulo or castillo.valor_hongo == valor_estrella:
            return castillo != self.castillo_nulo
        if valor_estrella < castillo.valor_hongo:
            return self._buscar_estrella_recursiva(castillo.hijo_izquierdo, valor_estrella)
        return self._buscar_estrella_recursiva(castillo.hijo_derecho, valor_estrella)
    
from collections import deque

def recorrer_por_niveles(self):
    """
    Recorre el árbol por niveles (BFS) usando una cola.
    Demuestra el uso de estructuras de cola en el contexto de árboles.
    """
    if self.castillo_bowser is None:  # o self.reino_rojo == self.castillo_nulo para Mario
        return []
    cola = deque([self.castillo_bowser])
    resultado = []
    while cola:
        nodo_actual = cola.popleft()
        resultado.append(nodo_actual.valor_hongo)
        if nodo_actual.hijo_izquierdo is not None:
            cola.append(nodo_actual.hijo_izquierdo)
        if nodo_actual.hijo_derecho is not None:
            cola.append(nodo_actual.hijo_derecho)
    return resultado