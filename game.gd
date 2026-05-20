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

func _ready():
	_musica.play()
	cargar_nivel(indice_nivel_actual)
	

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
	indice_nivel_actual += 1
	if indice_nivel_actual < niveles.size():
		cargar_nivel(indice_nivel_actual)
	elif indice_nivel_actual == niveles.size():
		print("¡Te has pasado todos los niveles!")
		
		if nodo_nivel_actual != null:
			nodo_nivel_actual.queue_free()
			
		get_tree().change_scene_to_file("res://Niveles/Fin.tscn") 
		
