import tkinter as tk
from tkinter import messagebox
import matplotlib.pyplot as plt

def mostrar_bienvenida_super_arboles():
    msg = (
        "🌟 ¡Bienvenido al Desafío Super Árboles Bros! 🌟\n\n"
        "Mario (Rojo) vs Bowser (Negro)\n"
        "¿Quién mantendrá el equilibrio del reino?"
    )
    print("[VISTA]", msg.replace('\n', ' '))
    _mostrar_ventana("Super Árboles Bros", msg)

def mostrar_resultado_super_arboles():
    msg = (
        "¡Desafío completado!\n\n"
        "Mario mantuvo su reino equilibrado incluso con hongos ordenados.\n"
        "Bowser perdió el control y su castillo se volvió una torre caótica.\n\n"
        "Revisa las gráficas para ver quién ganó."
    )
    print("[VISTA]", msg.replace('\n', ' '))
    _mostrar_ventana("Resultado - Super Árboles Bros", msg)

def mostrar_grafica_super_arboles(tamanos, tiempos_bowser, tiempos_mario, tipo_hongos):
    plt.figure(figsize=(9, 5))
    plt.plot(tamanos, tiempos_bowser, label='Bowser (ABB)', marker='o', color='black')
    plt.plot(tamanos, tiempos_mario, label='Mario (ARN)', marker='s', color='red')
    plt.title(f"Super Árboles Bros: Rendimiento con hongos {tipo_hongos}")
    plt.xlabel("Número de hongos")
    plt.ylabel("Tiempo de inserción (segundos)")
    plt.legend()
    plt.grid(True, linestyle='--', alpha=0.7)
    plt.tight_layout()
    plt.show()

def _mostrar_ventana(titulo, mensaje):
    raiz = tk.Tk()
    raiz.withdraw()
    messagebox.showinfo(titulo, mensaje)
    raiz.destroy()