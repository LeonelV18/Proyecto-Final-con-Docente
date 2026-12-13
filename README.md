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

## Problema y alcance

**Problema:** muchas personas usan internet todos los días, pero no conocen términos como *phishing*, *malware* o *cifrado*, y eso las hace más vulnerables a fraudes y ataques. Las formas habituales de aprenderlos, como cursos o lecturas técnicas, pueden resultar aburridas para un principiante.

**Alcance, lo que incluye el sistema:**

- Juego del ahorcado en consola, para un jugador.
- 12 palabras de tecnología en 3 categorías, cada una con un dato sobre su impacto en la sociedad.
- Validación de entradas, dibujo del ahorcado, varias partidas y estadísticas de la sesión.
- Versión del algoritmo en PSeInt y diagrama de flujo.

**Lo que no incluye:** interfaz gráfica, guardado de datos en archivos, conexión a internet ni modo multijugador.

## Cronograma de actividades (semanas 1 a 8)

| Semana | Unidad / tema | Actividad del proyecto |
|---|---|---|
| 1 | Unidad 1 · Tema 1 | Investigar los tipos de diagramas de funcionalidad y de arquitectura. Elegir el software a desarrollar: el juego del ahorcado. |
| 2 | Unidad 1 · Tema 2 | Autónomo 1: análisis y diseño con casos de uso, diagrama de flujo y arquitectura MVC. |
| 3 | Unidad 2 · Tema 3 | Configurar GitHub y el entorno de desarrollo (Python, Visual Studio y PSeInt). |
| 4 | Unidad 2 · Tema 4 | Autónomo 2: pseudocódigo en PSeInt y primera versión en Python, con la palabra fija PYTHON. |
| 5 | Unidad 3 · Tema 5 | Aplicar estructuras condicionales y repetitivas para validar entradas y controlar el ciclo del juego. |
| 6 | Unidad 3 · Tema 6 | Agregar estructuras de datos (listas, tuplas y diccionarios), funcionalidades más complejas y comentarios. |
| 7 | Unidad 4 · Tema 7 | Modularizar el código con funciones propias, hacer las pruebas y participar en el foro con la retroalimentación de compañeros. |
| 8 | Unidad 4 · Tema 8 | Entrega final: repositorio, README, diagramas, presentación y video demostrativo. |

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

## Análisis del software

### Comparación con otras formas de aprender o jugar

| Criterio | Ahorcado tradicional (papel o apps de juegos) | Cursos o cuestionarios de concientización | Este proyecto |
|---|---|---|---|
| Objetivo principal | Entretener | Enseñar | Entretener y enseñar |
| Enseña conceptos de tecnología | No, las palabras son generales | Sí | Sí, las 12 palabras son de tecnología |
| Explica el significado | No | Sí, con textos más largos | Sí, con un dato corto al terminar |
| Motivación del usuario | Alta, porque es un juego | Puede ser baja para principiantes | Alta, porque es un juego |
| Mide el progreso | Rara vez | Con calificaciones | Con estadísticas de partidas y efectividad |
| Requiere internet | Depende de la app | Por lo general sí | No |

**Similitudes:** igual que el ahorcado tradicional, usa la mecánica de adivinar letras con un límite de errores. Igual que los cursos de concientización, busca que el usuario aprenda términos de seguridad.

**Diferencias:** une las dos ideas. El juego mantiene la motivación y el dato final aporta el aprendizaje, sin textos largos.

**Patrón observado:** el aprendizaje funciona mejor cuando el usuario participa activamente. Por eso el dato se muestra justo después de la partida, cuando el jugador ya pensó en la palabra.

### Evolución del autónomo 2 a la versión final

| Aspecto | Autónomo 2 | Versión final |
|---|---|---|
| Palabras | Una fija: PYTHON | 12 al azar, en 3 categorías |
| Organización | Un solo bloque de código | 17 funciones propias |
| Estructuras de datos | Listas | Listas, tuplas y diccionarios |
| Dibujo del ahorcado | No tenía | Aparece paso a paso |
| Partidas | Una por ejecución | Menú y opción de jugar otra vez |
| Estadísticas | No tenía | Ganadas, perdidas, efectividad e historial |
| Aporte social | No tenía | Un dato educativo por palabra |

## Pruebas y resultados

Se ejecutaron 11 casos de prueba sobre `ahorcado.py`:

| # | Caso de prueba | Entrada | Resultado esperado | Resultado |
|---|---|---|---|---|
| 1 | Ganar una partida | Palabra PYTHON; letras T, H, O, N | Muestra «¡Felicidades! Ganaste» y el dato | ✅ Correcto |
| 2 | Perder una partida | Palabra PYTHON; letras A, E, I, U, Q, Z | Al sexto error muestra «¡Perdiste!» y el muñeco completo | ✅ Correcto |
| 3 | Escribir un número | `5` | Aviso «Ingrese solamente una letra»; no quita intento | ✅ Correcto |
| 4 | Escribir varias letras | `ab` | Mismo aviso; no quita intento | ✅ Correcto |
| 5 | Repetir una letra | `A` dos veces | Aviso «Ya ingresaste esa letra»; cuenta un solo error | ✅ Correcto |
| 6 | Escribir en minúsculas | `t`, `h`, `o`, `n` | Se convierten a mayúsculas y el jugador gana | ✅ Correcto |
| 7 | Letra repetida en la palabra | TELETRABAJO; letra `A` | Revela las 2 A a la vez | ✅ Correcto |
| 8 | Opción inválida en el menú | `7`, `x` y luego `2` | Dos avisos y acepta el 2 | ✅ Correcto |
| 9 | Estadísticas | 1 partida ganada y 1 perdida | Efectividad del 50 % e historial con 2 partidas | ✅ Correcto |
| 10 | Palabra al azar | 200 elecciones en Ciberseguridad | Salen las 4 palabras de la categoría | ✅ Correcto |
| 11 | Flujo completo | Jugar, no jugar otra vez, ver estadísticas y salir | Termina sin errores con «¡Gracias por jugar!» | ✅ Correcto |

**Resultado:** pasaron los 11 casos (100 %). El programa no se cae con entradas incorrectas y cumple todas las funcionalidades descritas.

## Conclusiones

- El sistema cumple su objetivo: las 11 pruebas pasaron y el juego muestra un dato educativo en cada partida.
- Las estructuras de datos simplificaron el código. La tupla `DIBUJOS` reemplaza siete condiciones con una sola línea, y el diccionario `BANCO_PALABRAS` permite agregar palabras sin tocar la lógica.
- Dividir el código en funciones lo hizo más fácil de leer, probar y corregir. Cada caso de prueba revisa una función concreta.
- **Extrapolación:** como la lógica no depende de las palabras, el mismo programa puede servir para otros temas (salud digital, redes, inteligencia artificial) con solo cambiar el contenido de `BANCO_PALABRAS`. Esto lo vuelve una herramienta reutilizable para enseñar.

## Archivos del repositorio

- `ahorcado.py`: código final del juego en Python.
- `Diagrama de flujo.png`: diagrama de flujo actualizado de la versión final.
- `ahorcado.psc`: el mismo algoritmo en pseudocódigo (PSeInt), con subprocesos, funciones y arreglos en lugar de diccionarios y tuplas.
- `README.md`: este documento.

## Versión en PSeInt

Para abrirla, ve a PSeInt y usa **Archivo → Abrir → ahorcado.psc**. Después configura el lenguaje en el perfil **Flexible** (Configurar → Opciones del lenguaje) y pulsa **Ejecutar**.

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

## Implicaciones y limitaciones

### Implicaciones

- **Concientización:** conocer palabras como *phishing* o *malware* es el primer paso para reconocer un fraude. Un juego hace que ese primer contacto sea más fácil.
- **Acceso:** el programa es gratuito, liviano y no necesita internet, así que puede usarse en escuelas o charlas con pocos recursos.
- **Reutilización:** como el contenido está separado de la lógica, docentes u otros estudiantes pueden adaptarlo a sus propios temas.
- **Riesgo:** un juego no reemplaza una capacitación completa en ciberseguridad. Aprender una palabra no garantiza que la persona cambie sus hábitos en internet.

### Limitaciones

- Funciona en consola, sin interfaz gráfica, lo que puede resultar menos atractivo para algunos usuarios.
- Tiene solo 12 palabras, así que se repiten después de varias partidas.
- Las palabras van sin tildes para comparar las letras sin errores (por ejemplo, FUNCION).
- Las estadísticas se pierden al cerrar el programa.
- Los datos educativos son generales y breves.
- Requiere tener Python instalado, lo que deja fuera a quien no tiene computadora.

### Mejoras futuras

- Guardar las estadísticas y las palabras en archivos.
- Más categorías y niveles de dificultad.
- Modo de dos jugadores.
- Interfaz gráfica o versión web para llegar a más personas.
