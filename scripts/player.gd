extends CharacterBody2D
class_name Player

@export var stats: Stats
@export var levels: Levels

const SPEED = 100.0
var input_vector: = Vector2.ZERO
var is_player_dead = false

@export var player_health: int

@onready var animation_tree: AnimationTree = $AnimationTree
@onready var playback = animation_tree.get("parameters/StateMachine/playback") as AnimationNodeStateMachinePlayback
@onready var hurtbox: Hurtbox = $Sprite2D/Hurtbox
@onready var effect_animation_player: AnimationPlayer = $EffectAnimationPlayer
@onready var hitbox: Hitbox = $Sprite2D/Hitbox
@onready var hearts_empty: TextureRect = $CanvasLayer/Control/Hearts_empty
@onready var hearts_full: TextureRect = $CanvasLayer/Control/Hearts_full
@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	stats = stats.duplicate()
	hurtbox.hurt.connect(take_hit.call_deferred)
	stats.no_health.connect(player_death)
	hearts_empty.size.x = stats.max_health * 13
	hearts_full.size.x = stats.health * 13


func _physics_process(delta: float) -> void:
	var state = playback.get_current_node()
	
	match state:
		"MoveState": move_state(delta)
		"AttackState":
			pass
		"wait": _die()

func take_hit(other_hitbox: Hitbox) -> void:
	stats.health -= other_hitbox.damage
	player_health = stats.health
	hearts_full.size.x = stats.health * 13
	effect_animation_player.play("blink")

func move_state(delta: float) -> void:
	input_vector = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if input_vector != Vector2.ZERO:
		hitbox.knockback_direction = input_vector.normalized()
		var direction_vector: = Vector2(input_vector.x, -input_vector.y)
		update_blend_positions(direction_vector)
		if input_vector.x > 0:
			$Sprite2D.scale.x = 1
		if input_vector.x < 0:
			$Sprite2D.scale.x = -1
	
	if Input.is_action_just_pressed("attack"):
		playback.travel("AttackState")
	
	velocity = input_vector * SPEED
	move_and_slide()

func player_death() -> void:
	is_player_dead = true

func _die() -> void:
	process_mode = Node.PROCESS_MODE_DISABLED
	sprite_2d.hide()
	Global.pierde_juego()

func update_blend_positions(direction_vector: Vector2) -> void:
	animation_tree.set("parameters/StateMachine/MoveState/RunState/blend_position", direction_vector)
	animation_tree.set("parameters/StateMachine/MoveState/StandState/blend_position", direction_vector)
	animation_tree.set("parameters/StateMachine/AttackState/blend_position", direction_vector)
