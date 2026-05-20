extends Control

@onready var boton_salir = $BotonSalir

@onready var label_resultados = $LabelResultados 
func _ready():
	boton_salir.pressed.connect(_on_boton_salir_pressed)
	var h = puntuacion.historial_final
	var total = h[0] + h[1] + h[2]
	
	label_resultados.text = "RESULTADOS:\n\n" + \
		"Nivel 1: " + str(h[0]) + "\n" + \
		"Nivel 2: " + str(h[1]) + "\n" + \
		"Nivel 3: " + str(h[2]) + "\n\n" + \
		"TOTAL: " + str(total)

func _on_boton_salir_pressed():
	get_tree().quit()
