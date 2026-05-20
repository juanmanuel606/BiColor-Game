extends Control

@onready var boton_salir = $BotonSalir

func _ready():
	boton_salir.pressed.connect(_on_boton_salir_pressed)

func _on_boton_salir_pressed():
	get_tree().quit()
