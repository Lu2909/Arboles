# Super Árboles Bros  
**Comparación Técnica entre Árbol Binario de Búsqueda (ABB) y Árbol Rojo-Negro (ARN)**

##  Descripción
Este proyecto implementa y compara dos estructuras fundamentales de árboles:
- **Mario (Rojo)**: Árbol Rojo-Negro (ARN) con balanceo automático.
- **Bowser (Negro)**: Árbol Binario de Búsqueda (ABB) sin balanceo.

## Cumplimiento por Fases

### **Fase 1: ABB (Bowser)**
- Estructura básica de nodo y árbol.
- Operaciones de inserción (`tragar_hongo`), búsqueda (`buscar_estrella`) y eliminación (`escupir_hongo`) recursivas.
- **Altura completa implementada** (`calcular_altura_castillo`) para análisis de peor caso.

### **Fase 2: ARN (Mario)**
- Nodo con atributo de color (`color_gorra`).
- **Reglas de balanceo tras inserción** implementadas.
- **Rotaciones izquierda/derecha** con explicación en comentarios.
- Verificación de estabilidad del balance.

### **Fase 3: Análisis Comparativo**
- Pruebas con datos **ordenados**, **aleatorios** y **descendentes**.
- **Medición de tiempos** de inserción.
- **Gráficas comparativas** que demuestran que el ARN mantiene O(log n) incluso en peor caso.


> "En el Reino de los Datos, solo el equilibrio garantiza la victoria."

## Estructura
- `model/`: Lógica de ABB, ARN y análisis.
- `controller/`: Orquestación de pruebas.
- `view/`: Interfaz con analogía segura.
- `main.py`: Punto de entrada.


## Ejecución
Debes de tener instalado la libreria: 
matplotlib
Paso 1: Abre la terminal en la carpeta del proyecto:
-Ejemplo
C:\Users\user>
Paso 2: Ejecuta este comando para instalar matplotlib:
C:\Users\user>python -m pip install matplotlib

```bash
pip install -r requirements.txt
python main.py
