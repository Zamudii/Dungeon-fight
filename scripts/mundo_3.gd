extends Node2D

func _ready() -> void:
	var player = get_player()
	player.hitbox.damage += 2

func get_player() -> Player:
	return get_tree().get_first_node_in_group("player")
