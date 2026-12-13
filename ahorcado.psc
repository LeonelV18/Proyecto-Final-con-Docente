// INSTITUCIÓN: UNIVERSIDAD INTERNACIONAL DEL ECUADOR
// NOMBRE: CRISTOPHER LEONEL ABARCA ZAMBRANO
// ASIGNATURA: LÓGICA DE PROGRAMACIÓN
// TEMA: JUEGO DEL AHORCADO (PROYECTO INTEGRADOR - VERSIÓN FINAL)
// HERRAMIENTA: PSEINT (perfil Flexible, arreglos desde 1)
// ==========================================================
// En Python se usan diccionarios y tuplas. PSeInt no los tiene,
// así que se representan con ARREGLOS:
//   categorias[c]      -> claves del diccionario BANCO_PALABRAS
//   palabras[c, n]     -> palabra n de la categoría c
//   datos[c, n]        -> dato de esa palabra (la tupla palabra-dato)
//   histPalabra[k] y histResultado[k] -> historial de partidas
// ==========================================================


// ---------------- DATOS DEL PROGRAMA ----------------

SubProceso CargarBanco(categorias, palabras, datos)
	categorias[1] <- "Ciberseguridad"
	palabras[1,1] <- "FIREWALL"
	datos[1,1] <- "Filtra el tráfico de red y protege a empresas y hogares de accesos no autorizados."
	palabras[1,2] <- "PHISHING"
	datos[1,2] <- "Engaña a las personas con correos falsos; conocerlo ayuda a no caer en fraudes."
	palabras[1,3] <- "CIFRADO"
	datos[1,3] <- "Protege la privacidad de mensajes, compras y datos bancarios en internet."
	palabras[1,4] <- "MALWARE"
	datos[1,4] <- "Programa malicioso que puede robar información o dañar equipos."

	categorias[2] <- "Programación"
	palabras[2,1] <- "PYTHON"
	datos[2,1] <- "Lenguaje usado en ciencia de datos, inteligencia artificial y educación."
	palabras[2,2] <- "ALGORITMO"
	datos[2,2] <- "Serie de pasos que hoy decide desde rutas de GPS hasta recomendaciones."
	palabras[2,3] <- "VARIABLE"
	datos[2,3] <- "Espacio de memoria donde un programa guarda un dato."
	palabras[2,4] <- "FUNCION"
	datos[2,4] <- "Bloque de código reutilizable que hace el software más ordenado."

	categorias[3] <- "Internet y sociedad"
	palabras[3,1] <- "INTERNET"
	datos[3,1] <- "Cambió la forma de estudiar, trabajar y comunicarnos en todo el mundo."
	palabras[3,2] <- "TELETRABAJO"
	datos[3,2] <- "Permite trabajar desde casa gracias a las redes y la nube."
	palabras[3,3] <- "SERVIDOR"
	datos[3,3] <- "Computadora que entrega páginas web, correos y aplicaciones a millones de usuarios."
	palabras[3,4] <- "ROBOTICA"
	datos[3,4] <- "Automatiza tareas en fábricas, hospitales y hogares."
FinSubProceso


// ---------------- PRESENTACIÓN ----------------

SubProceso MostrarTitulo
	Escribir "=================================="
	Escribir "        JUEGO DEL AHORCADO"
	Escribir "=================================="
FinSubProceso

SubProceso MostrarMenu
	Escribir ""
	Escribir "MENÚ PRINCIPAL"
	Escribir "  1. Jugar una partida"
	Escribir "  2. Ver estadísticas"
	Escribir "  3. Salir"
FinSubProceso

// Dibuja el muñeco según el número de errores (0 a 6).
SubProceso DibujarAhorcado(errores)
	Escribir "  +---+"
	Escribir "  |   |"
	Si errores >= 1 Entonces
		Escribir "  O   |"
	SiNo
		Escribir "      |"
	FinSi
	Segun errores Hacer
		0, 1:
			Escribir "      |"
		2:
			Escribir "  |   |"
		3:
			Escribir " /|   |"
		De Otro Modo:
			Escribir " /|\  |"
	FinSegun
	Si errores >= 6 Entonces
		Escribir " / \  |"
	SiNo
		Si errores = 5 Entonces
			Escribir " /    |"
		SiNo
			Escribir "      |"
		FinSi
	FinSi
	Escribir "========="
FinSubProceso

SubProceso MostrarEstado(categoria, oculta, errores, incorrectas)
	Escribir ""
	DibujarAhorcado(errores)
	Escribir "Categoría: ", categoria
	Escribir "Palabra:   ", oculta
	Escribir "Errores:   ", errores, " de 6"
	Si Longitud(incorrectas) > 0 Entonces
		Escribir "Fallidas:  ", incorrectas
	FinSi
FinSubProceso

SubProceso MostrarResultado(gano, palabra, dato)
	Escribir ""
	Escribir "=================================="
	Si gano Entonces
		Escribir "    ¡FELICIDADES! GANASTE."
	SiNo
		DibujarAhorcado(6)
		Escribir "  ¡PERDISTE! Se acabaron los intentos."
	FinSi
	Escribir "Palabra correcta: ", palabra
	Escribir "Dato: ", dato
	Escribir "=================================="
FinSubProceso

SubProceso MostrarEstadisticas(jugadas, ganadas, perdidas, histPalabra, histResultado)
	Definir k, efectividad Como Entero
	Escribir ""
	Escribir "---------- ESTADÍSTICAS ----------"
	Si jugadas = 0 Entonces
		Escribir "Aún no has jugado ninguna partida."
	SiNo
		efectividad <- trunc(ganadas * 100 / jugadas)
		Escribir "Partidas jugadas: ", jugadas
		Escribir "Ganadas:          ", ganadas
		Escribir "Perdidas:         ", perdidas
		Escribir "Efectividad:      ", efectividad, "%"
		Escribir ""
		Escribir "Historial:"
		Para k <- 1 Hasta jugadas Hacer
			Escribir "  ", k, ". ", histPalabra[k], " - ", histResultado[k]
		FinPara
	FinSi
FinSubProceso


// ---------------- ENTRADA Y VALIDACIÓN ----------------

// Pide un número del 1 al máximo hasta que sea válido.
Funcion opcion <- LeerOpcion(maximo)
	Definir opcion Como Entero
	Definir texto Como Cadena
	Definir valida Como Logico
	Repetir
		Escribir Sin Saltar "Elige una opción: "
		Leer texto
		valida <- Longitud(texto) = 1 Y texto >= "1" Y texto <= ConvertirATexto(maximo)
		Si NO valida Entonces
			Escribir "Opción no válida. Escribe un número del 1 al ", maximo, "."
		FinSi
	Hasta Que valida
	opcion <- ConvertirANumero(texto)
FinFuncion

Funcion cat <- ElegirCategoria(categorias)
	Definir cat, c Como Entero
	Escribir ""
	Escribir "CATEGORÍAS"
	Para c <- 1 Hasta 3 Hacer
		Escribir "  ", c, ". ", categorias[c]
	FinPara
	cat <- LeerOpcion(3)
FinFuncion

// Devuelve Verdadero si la letra ya está en la cadena de letras usadas.
Funcion usada <- YaUsada(usadas, letra)
	Definir usada Como Logico
	Definir i Como Entero
	usada <- Falso
	Para i <- 1 Hasta Longitud(usadas) Hacer
		Si Subcadena(usadas, i, i) = letra Entonces
			usada <- Verdadero
		FinSi
	FinPara
FinFuncion

// Pide una letra válida que no se haya usado. Las entradas
// inválidas o repetidas NO quitan intentos.
Funcion letra <- PedirLetra(usadas)
	Definir letra Como Cadena
	Definir valida Como Logico
	Repetir
		Escribir ""
		Escribir Sin Saltar "Ingrese una letra: "
		Leer letra
		letra <- Mayusculas(letra)
		valida <- Falso
		Si Longitud(letra) <> 1 O letra < "A" O letra > "Z" Entonces
			Escribir "Ingrese solamente una letra."
		SiNo
			Si YaUsada(usadas, letra) Entonces
				Escribir "Ya ingresaste esa letra."
			SiNo
				valida <- Verdadero
			FinSi
		FinSi
	Hasta Que valida
FinFuncion

Funcion respuesta <- PreguntarSiNo(mensaje)
	Definir respuesta Como Logico
	Definir texto Como Cadena
	Repetir
		Escribir ""
		Escribir Sin Saltar mensaje
		Leer texto
		texto <- Mayusculas(texto)
		Si texto <> "S" Y texto <> "N" Entonces
			Escribir "Responde S (sí) o N (no)."
		FinSi
	Hasta Que texto = "S" O texto = "N"
	respuesta <- texto = "S"
FinFuncion


// ---------------- LÓGICA DEL JUEGO ----------------

// Muestra las 2 primeras letras como pista y el resto con guiones.
Funcion oculta <- CrearOculta(palabra)
	Definir oculta Como Cadena
	Definir i Como Entero
	oculta <- ""
	Para i <- 1 Hasta Longitud(palabra) Hacer
		Si i <= 2 Entonces
			oculta <- Concatenar(oculta, Subcadena(palabra, i, i))
		SiNo
			oculta <- Concatenar(oculta, "_")
		FinSi
	FinPara
FinFuncion

// Revela todas las apariciones de la letra en la palabra oculta.
// Devuelve Verdadero si la letra estaba (acierto).
Funcion acierto <- RevelarLetra(palabra, oculta Por Referencia, letra)
	Definir acierto Como Logico
	Definir nueva Como Cadena
	Definir i Como Entero
	acierto <- Falso
	nueva <- ""
	Para i <- 1 Hasta Longitud(palabra) Hacer
		Si Subcadena(palabra, i, i) = letra Entonces
			nueva <- Concatenar(nueva, letra)
			acierto <- Verdadero
		SiNo
			nueva <- Concatenar(nueva, Subcadena(oculta, i, i))
		FinSi
	FinPara
	oculta <- nueva
FinFuncion

// Verdadero si ya no quedan guiones bajos en la palabra oculta.
Funcion completa <- PalabraCompleta(oculta)
	Definir completa Como Logico
	Definir i Como Entero
	completa <- Verdadero
	Para i <- 1 Hasta Longitud(oculta) Hacer
		Si Subcadena(oculta, i, i) = "_" Entonces
			completa <- Falso
		FinSi
	FinPara
FinFuncion

SubProceso RegistrarResultado(gano, palabra, jugadas Por Referencia, ganadas Por Referencia, perdidas Por Referencia, histPalabra, histResultado)
	jugadas <- jugadas + 1
	histPalabra[jugadas] <- palabra
	Si gano Entonces
		ganadas <- ganadas + 1
		histResultado[jugadas] <- "Ganada"
	SiNo
		perdidas <- perdidas + 1
		histResultado[jugadas] <- "Perdida"
	FinSi
FinSubProceso

// Controla una partida completa.
SubProceso JugarPartida(categorias, palabras, datos, jugadas Por Referencia, ganadas Por Referencia, perdidas Por Referencia, histPalabra, histResultado)
	Definir cat, num, errores Como Entero
	Definir palabra, dato, oculta, letra, usadas, incorrectas Como Cadena
	Definir acierto, gano Como Logico

	cat <- ElegirCategoria(categorias)
	num <- Aleatorio(1, 4)              // Palabra al azar de la categoría.
	palabra <- palabras[cat, num]
	dato <- datos[cat, num]
	oculta <- CrearOculta(palabra)
	errores <- 0
	usadas <- ""
	incorrectas <- ""

	// Sigue mientras queden intentos y letras ocultas.
	Mientras errores < 6 Y NO PalabraCompleta(oculta) Hacer
		MostrarEstado(categorias[cat], oculta, errores, incorrectas)
		letra <- PedirLetra(usadas)
		usadas <- Concatenar(usadas, letra)
		acierto <- RevelarLetra(palabra, oculta, letra)
		Si acierto Entonces
			Escribir "¡Correcto! La letra existe."
		SiNo
			errores <- errores + 1
			incorrectas <- Concatenar(incorrectas, Concatenar(letra, " "))
			Escribir "¡Incorrecto! Pierdes un intento."
		FinSi
	FinMientras

	gano <- PalabraCompleta(oculta)
	MostrarResultado(gano, palabra, dato)
	RegistrarResultado(gano, palabra, jugadas, ganadas, perdidas, histPalabra, histResultado)
FinSubProceso


// ---------------- PROGRAMA PRINCIPAL ----------------

Algoritmo ahorcado
	Definir categorias, palabras, datos, histPalabra, histResultado Como Cadena
	Dimension categorias[3], palabras[3,4], datos[3,4], histPalabra[100], histResultado[100]
	Definir jugadas, ganadas, perdidas, opcion Como Entero
	Definir salir, otra Como Logico

	CargarBanco(categorias, palabras, datos)
	jugadas <- 0
	ganadas <- 0
	perdidas <- 0
	salir <- Falso

	MostrarTitulo
	Repetir
		MostrarMenu
		opcion <- LeerOpcion(3)
		Segun opcion Hacer
			1:
				Repetir
					JugarPartida(categorias, palabras, datos, jugadas, ganadas, perdidas, histPalabra, histResultado)
					otra <- PreguntarSiNo("¿Quieres jugar otra vez? (S/N): ")
				Hasta Que NO otra
			2:
				MostrarEstadisticas(jugadas, ganadas, perdidas, histPalabra, histResultado)
			De Otro Modo:
				salir <- Verdadero
		FinSegun
	Hasta Que salir

	MostrarEstadisticas(jugadas, ganadas, perdidas, histPalabra, histResultado)
	Escribir ""
	Escribir "¡Gracias por jugar!"
FinAlgoritmo
