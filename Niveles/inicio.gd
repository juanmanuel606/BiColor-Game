extends Control

@onready var boton_inicio = $BotonInicio

func _ready() -> void:
	boton_inicio.pressed.connect(_on_boton_inicio_pressed)

func _on_boton_inicio_pressed():
		get_tree().change_scene_to_file("res://Juego.tscn")
