extends CharacterBody2D

@onready var _sprite_w = $spriteW
@onready var _sprite_b = $spriteB

@onready var _run_sound = $Run
@onready var _jump_sound = $Jump

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

const ANIMATION_STATES = {
	IDLE = "idle", 
	JUMP = "jump", 
	RUN = "run"
}

const CONTROL_KEYS = {
	UP = "ui_up", 
	LEFT = "ui_left", 
	RIGHT = "ui_right"
}

var current_animation = ""
var coins_collected = 0
var first_jump = true

var sprite_activo: AnimatedSprite2D

var posicion_inicial : Vector2

func _ready() -> void:
	_sprite_w.visible = true
	_sprite_b.visible = false
	
	sprite_activo = _sprite_w
	current_animation = ANIMATION_STATES.IDLE
	sprite_activo.play(current_animation)
	posicion_inicial = global_position

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity += get_gravity() * delta

	var direction := Input.get_axis(CONTROL_KEYS.LEFT, CONTROL_KEYS.RIGHT)
	if direction:
		velocity.x = direction * SPEED
		if not _run_sound.playing and is_on_floor():
			_run_sound.play()
		sprite_activo.flip_h = direction < 0
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if Input.is_action_just_pressed(CONTROL_KEYS.UP) and is_on_floor():
		velocity.y = JUMP_VELOCITY
		_jump_sound.play()
	if not is_on_floor():
		play_animation(ANIMATION_STATES.JUMP)
	else:
		first_jump = true
		
		if direction != 0:
			play_animation(ANIMATION_STATES.RUN)
		else:
			play_animation(ANIMATION_STATES.IDLE)
	move_and_slide()

func play_animation(animation: String):
	if current_animation != animation:
		current_animation = animation
		sprite_activo.play(animation)

func cambiar_color_jugador(dimension_blanca: bool):
	var mirando_izquierda = sprite_activo.flip_h
	
	if dimension_blanca:
		_sprite_w.visible = true
		_sprite_b.visible = false
		sprite_activo = _sprite_w
	else:
		_sprite_w.visible = false
		_sprite_b.visible = true
		sprite_activo = _sprite_b
		
	sprite_activo.flip_h = mirando_izquierda
	sprite_activo.play(current_animation)

func reaparecer():
	global_position = posicion_inicial
	velocity = Vector2.ZERO
