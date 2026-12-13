# INSTITUCIÓN: UNIVERSIDAD INTERNACIONAL DEL ECUADOR
# NOMBRE: CRISTOPHER LEONEL ABARCA ZAMBRANO
# ASIGNATURA: LÓGICA DE PROGRAMACIÓN
# TEMA: JUEGO DEL AHORCADO (PROYECTO INTEGRADOR - VERSIÓN FINAL)
# LENGUAJE: PYTHON
# ==========================================================
#   JUEGO DEL AHORCADO
#   Versión final: estructuras de datos (listas, tuplas y
#   diccionarios) y código modular con funciones propias.
# ==========================================================

import random

# ----------------------------------------------------------
# 1. DATOS DEL PROGRAMA (constantes)
# ----------------------------------------------------------

MAX_ERRORES = 6      # El jugador pierde al llegar a este límite.
LETRAS_PISTA = 2     # Letras que se muestran al inicio como ayuda.

# DICCIONARIO: cada categoría (clave) guarda una LISTA de TUPLAS.
# Cada tupla tiene (palabra, dato): la palabra a adivinar y un dato
# sobre cómo esa tecnología impacta en la sociedad.
# Se usan tuplas porque la palabra y su dato no deben cambiar.
BANCO_PALABRAS = {
    "Ciberseguridad": [
        ("FIREWALL", "Filtra el tráfico de red y protege a empresas y hogares de accesos no autorizados."),
        ("PHISHING", "Engaña a las personas con correos falsos; conocerlo ayuda a no caer en fraudes."),
        ("CIFRADO", "Protege la privacidad de mensajes, compras y datos bancarios en internet."),
        ("MALWARE", "Programa malicioso que puede robar información o dañar equipos."),
    ],
    "Programación": [
        ("PYTHON", "Lenguaje usado en ciencia de datos, inteligencia artificial y educación."),
        ("ALGORITMO", "Serie de pasos que hoy decide desde rutas de GPS hasta recomendaciones."),
        ("VARIABLE", "Espacio de memoria donde un programa guarda un dato."),
        ("FUNCION", "Bloque de código reutilizable que hace el software más ordenado."),
    ],
    "Internet y sociedad": [
        ("INTERNET", "Cambió la forma de estudiar, trabajar y comunicarnos en todo el mundo."),
        ("TELETRABAJO", "Permite trabajar desde casa gracias a las redes y la nube."),
        ("SERVIDOR", "Computadora que entrega páginas web, correos y aplicaciones a millones de usuarios."),
        ("ROBOTICA", "Automatiza tareas en fábricas, hospitales y hogares."),
    ],
}

# TUPLA: dibujos del ahorcado. La posición coincide con el número de
# errores (0 a 6). Es una tupla porque los dibujos nunca cambian.
DIBUJOS = (
    """
     +---+
     |   |
         |
         |
         |
         |
    =========""",
    """
     +---+
     |   |
     O   |
         |
         |
         |
    =========""",
    """
     +---+
     |   |
     O   |
     |   |
         |
         |
    =========""",
    """
     +---+
     |   |
     O   |
    /|   |
         |
         |
    =========""",
    """
     +---+
     |   |
     O   |
    /|\\  |
         |
         |
    =========""",
    """
     +---+
     |   |
     O   |
    /|\\  |
    /    |
         |
    =========""",
    """
     +---+
     |   |
     O   |
    /|\\  |
    / \\  |
         |
    =========""",
)

# TUPLA con las opciones del menú principal (no cambian).
OPCIONES_MENU = ("Jugar una partida", "Ver estadísticas", "Salir")


# ----------------------------------------------------------
# 2. FUNCIONES DE PRESENTACIÓN (mostrar información)
# ----------------------------------------------------------

def mostrar_titulo():
    """Muestra el encabezado del juego."""
    print("\n==================================")
    print("        JUEGO DEL AHORCADO")
    print("==================================")


def mostrar_menu():
    """Muestra el menú recorriendo la tupla OPCIONES_MENU."""
    print("\nMENÚ PRINCIPAL")
    for numero, opcion in enumerate(OPCIONES_MENU, start=1):
        print(f"  {numero}. {opcion}")


def mostrar_estado(partida):
    """Muestra el dibujo, la palabra oculta y las letras falladas."""
    print(DIBUJOS[partida["errores"]])
    print("\nCategoría:", partida["categoria"])
    print("Palabra:  ", " ".join(partida["oculta"]))
    print("Errores:  ", partida["errores"], "de", MAX_ERRORES)
    if partida["incorrectas"]:
        print("Fallidas: ", ", ".join(partida["incorrectas"]))


def mostrar_resultado(partida, gano):
    """Muestra si el jugador ganó o perdió y el dato de la palabra."""
    print("\n==================================")
    if gano:
        print("    ¡FELICIDADES! GANASTE.")
    else:
        print(DIBUJOS[MAX_ERRORES])
        print("\n  ¡PERDISTE! Se acabaron los intentos.")
    print("Palabra correcta:", partida["palabra"])
    print("Dato:", partida["dato"])
    print("==================================")


def mostrar_estadisticas(estadisticas):
    """Muestra el resumen de partidas guardado en el diccionario."""
    print("\n---------- ESTADÍSTICAS ----------")
    if estadisticas["jugadas"] == 0:
        print("Aún no has jugado ninguna partida.")
        return

    print("Partidas jugadas:", estadisticas["jugadas"])
    print("Ganadas:         ", estadisticas["ganadas"])
    print("Perdidas:        ", estadisticas["perdidas"])
    porcentaje = estadisticas["ganadas"] * 100 / estadisticas["jugadas"]
    print(f"Efectividad:      {porcentaje:.0f}%")

    print("\nHistorial:")
    # Cada elemento del historial es una tupla (palabra, resultado).
    for numero, (palabra, resultado) in enumerate(estadisticas["historial"], start=1):
        print(f"  {numero}. {palabra} - {resultado}")


# ----------------------------------------------------------
# 3. FUNCIONES DE ENTRADA (pedir y validar datos)
# ----------------------------------------------------------

def leer_opcion(minimo, maximo):
    """Pide un número entre mínimo y máximo hasta que sea válido."""
    while True:
        opcion = input("Elige una opción: ").strip()
        if opcion.isdigit() and minimo <= int(opcion) <= maximo:
            return int(opcion)
        print(f"Opción no válida. Escribe un número del {minimo} al {maximo}.")


def elegir_categoria():
    """Muestra las categorías (claves del diccionario) y devuelve la elegida."""
    categorias = list(BANCO_PALABRAS.keys())  # Lista con los nombres.
    print("\nCATEGORÍAS")
    for numero, categoria in enumerate(categorias, start=1):
        print(f"  {numero}. {categoria}")
    opcion = leer_opcion(1, len(categorias))
    return categorias[opcion - 1]


def pedir_letra(letras_usadas):
    """Pide una letra válida que no se haya usado antes.

    Las entradas inválidas o repetidas no quitan intentos.
    """
    while True:
        # upper() convierte a mayúscula y strip() elimina espacios.
        letra = input("\nIngrese una letra: ").upper().strip()

        if len(letra) != 1 or not letra.isalpha():
            print("Ingrese solamente una letra.")
        elif letra in letras_usadas:
            print("Ya ingresaste esa letra.")
        else:
            return letra


def preguntar_si_no(mensaje):
    """Devuelve True si el usuario responde S y False si responde N."""
    while True:
        respuesta = input(mensaje).upper().strip()
        if respuesta in ("S", "N"):
            return respuesta == "S"
        print("Responde S (sí) o N (no).")


# ----------------------------------------------------------
# 4. FUNCIONES DE LÓGICA DEL JUEGO
# ----------------------------------------------------------

def elegir_palabra(categoria):
    """Escoge al azar una tupla (palabra, dato) de la categoría."""
    return random.choice(BANCO_PALABRAS[categoria])


def crear_oculta(palabra):
    """Devuelve una LISTA con las primeras letras y guiones bajos.

    Se usa una lista porque los textos no se pueden modificar por
    posición y las listas sí.
    """
    oculta = []
    for i in range(len(palabra)):
        if i < LETRAS_PISTA:
            oculta.append(palabra[i])
        else:
            oculta.append("_")
    return oculta


def revelar_letra(palabra, oculta, letra):
    """Revela todas las apariciones de la letra.

    Devuelve True si la letra estaba en la palabra (acierto).
    """
    acierto = False
    for i in range(len(palabra)):
        if palabra[i] == letra:
            oculta[i] = letra
            acierto = True
    return acierto


def palabra_completa(oculta):
    """True si ya no quedan guiones bajos en la palabra oculta."""
    return "_" not in oculta


def crear_partida(categoria):
    """Crea el DICCIONARIO con todos los datos de una partida."""
    palabra, dato = elegir_palabra(categoria)  # Desempaquetar la tupla.
    return {
        "categoria": categoria,
        "palabra": palabra,
        "dato": dato,
        "oculta": crear_oculta(palabra),
        "errores": 0,
        "usadas": [],       # Lista de todas las letras intentadas.
        "incorrectas": [],  # Lista de las letras que no estaban.
    }


def jugar_partida(categoria):
    """Controla una partida completa. Devuelve (palabra, gano)."""
    partida = crear_partida(categoria)

    # La partida sigue mientras queden intentos y letras ocultas.
    while partida["errores"] < MAX_ERRORES and not palabra_completa(partida["oculta"]):
        mostrar_estado(partida)
        letra = pedir_letra(partida["usadas"])
        partida["usadas"].append(letra)

        if revelar_letra(partida["palabra"], partida["oculta"], letra):
            print("¡Correcto! La letra existe.")
        else:
            partida["errores"] += 1
            partida["incorrectas"].append(letra)
            print("¡Incorrecto! Pierdes un intento.")

    gano = palabra_completa(partida["oculta"])
    mostrar_resultado(partida, gano)
    return partida["palabra"], gano


def registrar_resultado(estadisticas, palabra, gano):
    """Actualiza el DICCIONARIO de estadísticas con la partida jugada."""
    estadisticas["jugadas"] += 1
    if gano:
        estadisticas["ganadas"] += 1
        resultado = "Ganada"
    else:
        estadisticas["perdidas"] += 1
        resultado = "Perdida"
    estadisticas["historial"].append((palabra, resultado))  # Tupla.


# ----------------------------------------------------------
# 5. PROGRAMA PRINCIPAL
# ----------------------------------------------------------

def main():
    """Punto de entrada: muestra el menú hasta que el jugador sale."""
    estadisticas = {"jugadas": 0, "ganadas": 0, "perdidas": 0, "historial": []}

    mostrar_titulo()
    salir = False
    while not salir:
        mostrar_menu()
        opcion = leer_opcion(1, len(OPCIONES_MENU))

        if opcion == 1:
            jugar_otra = True
            while jugar_otra:
                categoria = elegir_categoria()
                palabra, gano = jugar_partida(categoria)
                registrar_resultado(estadisticas, palabra, gano)
                jugar_otra = preguntar_si_no("\n¿Quieres jugar otra vez? (S/N): ")
        elif opcion == 2:
            mostrar_estadisticas(estadisticas)
        else:
            salir = True

    mostrar_estadisticas(estadisticas)
    print("\n¡Gracias por jugar!")


# Solo se ejecuta main() si este archivo se corre directamente.
if __name__ == "__main__":
    try:
        main()
    except (KeyboardInterrupt, EOFError):
        print("\n\nJuego terminado. ¡Hasta pronto!")