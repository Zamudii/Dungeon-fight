extends CharacterBody2D
class_name enemy_eskeleton

@export var min_range: = 4
@export var max_range: = 90
const SPEED = 20
const FRICTION = 400
var is_enemy_dead = false

@export var stats: Stats
@export var levels: Levels

@onready var sprite_2d: Sprite2D = $Sprite2D
@onready var animation_tree: AnimationTree = $AnimationTree
@onready var playback = animation_tree.get("parameters/StateMachine/playback") as AnimationNodeStateMachinePlayback
@onready var ray_cast_2d: RayCast2D = $RayCast2D
@onready var hurtbox: Hurtbox = $Hurtbox
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var hitbox: Hitbox = $Hitbox
@onready var navigation_agent_2d: NavigationAgent2D = $NavigationAgent2D

func _ready() -> void:
	stats = stats.duplicate()
	hurtbox.hurt.connect(take_hit.call_deferred)
	stats.no_health.connect(death_enemy)

func _physics_process(delta: float) -> void:
	var state = playback.get_current_node()
	match state:
		"idle": pass
		"chase":
			var player = get_player()
			if player is Player:
				navigation_agent_2d.target_position = player.global_position
				var next_point = navigation_agent_2d.get_next_path_position()
				velocity = global_position.direction_to(next_point) * SPEED
				sprite_2d.scale.x = sign(velocity.x)
				hitbox.scale.x = sign(velocity.x)
			else:
				velocity = Vector2.ZERO
			can_attack_player()
			move_and_slide()
		"wait": 
			Global.kill_count += 1
			levels.kill_count += 1
			Global.avanza_primer_nivel()
			Global.avanza_segundo_nivel()
			Global.avanza_tercer_nivel()
			queue_free()
		"attack": pass
		"hurt": 
			velocity = velocity.move_toward(Vector2.ZERO, FRICTION * delta)
			move_and_slide()

func take_hit(other_hitbox: Hitbox) -> void:
	stats.health -= other_hitbox.damage
	velocity = other_hitbox.knockback_direction *  150
	playback.start("hurt")

func death_enemy() -> void:
	is_enemy_dead = true
	is_dead_enemy(is_enemy_dead)
	playback.start("death")

func is_dead_enemy(is_dead: bool) -> bool:
	var result = is_dead
	return result

func get_player() -> Player:
	return get_tree().get_first_node_in_group("player")

func is_character_in_range() -> bool:
	var result = false
	var player: = get_player()
	if player is Player:
		var distance_to_player = global_position.distance_to(player.global_position)
		if distance_to_player < max_range and distance_to_player > min_range:
			result = true
	return result

func can_see_player() -> bool:
	if not is_character_in_range(): return false
	var player: = get_player()
	ray_cast_2d.target_position = player.global_position - global_position - Vector2(0,-15)
	var has_los_to_player: = not ray_cast_2d.is_colliding()
	return has_los_to_player

func can_attack_player() -> void:
	var player = get_player()
	if player is Player:
		var distance_to_player = global_position.distance_to(player.global_position)
		if distance_to_player < 20: playback.start("attack")
