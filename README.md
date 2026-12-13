# Juego del Ahorcado – Proyecto Integrador

**Nombre del proyecto:** El impacto de las nuevas tecnologías en la sociedad: Juego del Ahorcado educativo en Python
**Institución:** Universidad Internacional del Ecuador
**Carrera:** Ingeniería en Ciberseguridad
**Asignatura:** Lógica de Programación
**Docente:** Estefanía Vanessa Heredia Jiménez
**Curso / paralelo:** 1-CIB-1B
**Fecha:** diciembre de 2026

## Integrantes

- Cristopher Leonel Abarca Zambrano

## Objetivo del sistema

Desarrollar un juego del ahorcado funcional en Python que, además de entretener, enseñe conceptos de tecnología. Cada palabra está relacionada con la ciberseguridad, la programación o internet, y al terminar la partida el programa muestra un dato sobre cómo esa tecnología impacta en la sociedad.

## Relación con el impacto de la tecnología en la sociedad

La tecnología cambió la forma en que estudiamos, trabajamos y nos comunicamos, y también trajo riesgos nuevos como el phishing o el malware. Este proyecto usa un juego sencillo para que el usuario aprenda estos términos de forma entretenida: aprender jugando es otra forma en que la tecnología transforma la educación.

## Descripción de funcionalidades

| Funcionalidad | Descripción |
|---|---|
| Menú principal | Jugar una partida, ver estadísticas o salir. |
| Categorías | Ciberseguridad, Programación e Internet y sociedad. |
| Palabra al azar | El programa escoge una palabra aleatoria de la categoría elegida (módulo `random`). |
| Pista inicial | Se muestran las dos primeras letras de la palabra. |
| Dibujo del ahorcado | El muñeco se dibuja paso a paso según los errores (máximo 6). |
| Validación de entradas | Solo acepta una letra; números, símbolos o letras repetidas no quitan intentos. |
| Letras falladas | Muestra las letras incorrectas que ya se intentaron. |
| Dato educativo | Al terminar, muestra un dato sobre el impacto social de la palabra. |
| Jugar otra vez | Permite jugar varias partidas sin cerrar el programa. |
| Estadísticas | Cuenta partidas jugadas, ganadas, perdidas, efectividad e historial. |

## Estructuras de datos utilizadas

| Estructura | Dónde se usa | Para qué |
|---|---|---|
| **Diccionario** | `BANCO_PALABRAS` | Cada categoría (clave) guarda su lista de palabras. |
| **Diccionario** | `partida` | Agrupa los datos de la partida: palabra, oculta, errores y letras. |
| **Diccionario** | `estadisticas` | Guarda partidas jugadas, ganadas, perdidas e historial. |
| **Lista** | `oculta` | Lo que ve el jugador; se puede modificar por posición. |
| **Lista** | `usadas`, `incorrectas`, `historial` | Registran letras intentadas y partidas jugadas. |
| **Tupla** | `(palabra, dato)` | Cada palabra con su dato; no deben cambiar. |
| **Tupla** | `DIBUJOS`, `OPCIONES_MENU` | Dibujos del ahorcado y opciones del menú, que son fijos. |

## Organización del código (funciones propias)

El código está dividido en funciones, cada una con una sola tarea:

- **Presentación:** `mostrar_titulo()`, `mostrar_menu()`, `mostrar_estado()`, `mostrar_resultado()`, `mostrar_estadisticas()`
- **Entrada y validación:** `leer_opcion()`, `elegir_categoria()`, `pedir_letra()`, `preguntar_si_no()`
- **Lógica del juego:** `elegir_palabra()`, `crear_oculta()`, `revelar_letra()`, `palabra_completa()`, `crear_partida()`, `jugar_partida()`, `registrar_resultado()`
- **Programa principal:** `main()`

También se aplican estructuras **condicionales** (`if / elif / else`) y **repetitivas** (`while`, `for`).

## Archivos del repositorio

- `ahorcado.py`: código final del juego en Python.
- `Diagrama de flujo.png`: diagrama de flujo actualizado de la versión final.
- `ahorcado.psc`: algoritmo base en pseudocódigo (PSeInt) del autónomo 2.
- `README.md`: este documento.

## Cómo ejecutar el programa

1. Instalar Python 3 desde [python.org](https://www.python.org/).
2. Descargar o clonar este repositorio.
3. Abrir una terminal en la carpeta del proyecto.
4. Ejecutar: `python ahorcado.py`
5. Elegir una opción del menú y escribir una letra cuando el programa la pida.

## Herramientas utilizadas

- **Lenguaje:** Python 3
- **Editor:** Visual Studio
- **Control de versiones:** Git y GitHub
- **Pseudocódigo:** PSeInt
- **Diagramas:** draw.io

## Limitaciones y mejoras futuras

- El juego funciona en consola, sin interfaz gráfica.
- Las palabras se escriben sin tildes para facilitar la comparación de letras.
- Las estadísticas se pierden al cerrar el programa; se podrían guardar en un archivo.
- Se podrían agregar más categorías, niveles de dificultad y modo de dos jugadores.