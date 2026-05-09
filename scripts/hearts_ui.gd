extends Control

@export var player_stats: Stats

@onready var hearts_empty: TextureRect = $HeartsEmpty
@onready var hearts_full: TextureRect = $HeartsFull


func _ready() -> void:
	set_empty_hearts(player_stats.max_health)
	set_full_hearts(10)

func update_ui() -> void:
	player_stats.the_health_changed.connect(set_full_hearts)

func _process(_delta: float) -> void:
	update_ui()

func get_player() -> Player:
	return get_tree().get_first_node_in_group("player")

func set_empty_hearts(value: int) -> void:
	hearts_empty.size.x = value * 13

func set_full_hearts(number: int) -> void:
	hearts_full.size.x = number * 13
