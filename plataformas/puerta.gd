extends Area2D

func _ready():
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.name == "Jugador": 
		var mundo_global = get_tree().current_scene
		if mundo_global.has_method("avanzar_nivel"):
			mundo_global.avanzar_nivel()
