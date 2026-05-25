extends Node2D

@onready var contenedor_nivel = $ContenedorNivel

@onready var _sonido_cambiar = $CambiarDimension
@onready var _musica = $MusicaFondo
@onready var _entrar_portal = $CambiarNivel

var niveles: Array[String] = [
	"res://Niveles/Uno/PrimerNivel.tscn", 
	"res://Niveles/Dos/SegundoNivel.tscn",
	"res://Niveles/Tres/TercerNivel.tscn",
]

var indice_nivel_actual: int = 0
var nodo_nivel_actual: Node2D = null
var dimension_blanca: bool = false

const PUNTOS_MAXIMOS: float = 15000.0
const DISMINUCION_POR_SEGUNDO: float = 100.0 # Pierde 100 puntos por segundo

var puntos_actuales: float = PUNTOS_MAXIMOS
var historial_puntos: Array[int] = [0, 0, 0] # Guarda los puntos de Nivel 1, 2 y 3

func _ready():
	_musica.play()
	cargar_nivel(indice_nivel_actual)


func _process(delta):
	if nodo_nivel_actual:
		puntos_actuales -= DISMINUCION_POR_SEGUNDO * delta
		if puntos_actuales < 0: puntos_actuales = 0
		
		var label = nodo_nivel_actual.get_node_or_null("CanvasLayer/PuntosLabel")
		if label:
			label.text = "Puntos: " + str(int(puntos_actuales))


func _input(event):
	
	if event.is_action_pressed("cambiar_dimension"):
		dimension_blanca = !dimension_blanca
		actualizar_dimension_en_nivel()


func cargar_nivel(indice: int):
	if nodo_nivel_actual != null:
		nodo_nivel_actual.queue_free()
	
	var ruta_nivel = niveles[indice]
	var escena_precargada = load(ruta_nivel)
	nodo_nivel_actual = escena_precargada.instantiate()
	contenedor_nivel.add_child(nodo_nivel_actual)
	
	dimension_blanca = true
	actualizar_dimension_en_nivel()


func actualizar_dimension_en_nivel():
	_sonido_cambiar.play()
	if nodo_nivel_actual:
		
		var esc_negro = nodo_nivel_actual.get_node_or_null("EscenarioNegro")
		var esc_blanco = nodo_nivel_actual.get_node_or_null("EscenarioBlanco")
		
		if esc_negro and esc_blanco:
			alternar_nodo(esc_negro, !dimension_blanca) 
			alternar_nodo(esc_blanco, dimension_blanca)
		
		var personaje = nodo_nivel_actual.get_node_or_null("Jugador")
		if personaje and personaje.has_method("cambiar_color_jugador"):
			personaje.cambiar_color_jugador(dimension_blanca)


func alternar_nodo(nodo: Node2D, activar: bool):
	nodo.visible = activar
	nodo.process_mode = PROCESS_MODE_INHERIT if activar else PROCESS_MODE_DISABLED


func avanzar_nivel():
	_entrar_portal.play()
	historial_puntos[indice_nivel_actual] = int(puntos_actuales)
	indice_nivel_actual += 1
	if indice_nivel_actual < niveles.size():
		call_deferred("cargar_nivel", indice_nivel_actual)
		puntos_actuales = PUNTOS_MAXIMOS
	elif indice_nivel_actual == niveles.size():
		print("¡Te has pasado todos los niveles!")
		
		if nodo_nivel_actual != null:
			nodo_nivel_actual.queue_free()
		puntuacion.historial_final = historial_puntos
		get_tree().change_scene_to_file("res://Niveles/Fin.tscn") 
		
