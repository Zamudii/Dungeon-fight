class_name global_manager
extends Node

var kill_count: = 0
var current_level: = "menu_principal"
var next_level: = "mundo_1"

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	avanza_primer_nivel()
	avanza_segundo_nivel()
	avanza_tercer_nivel()

func inicia_juego() -> void:
	kill_count = 0
	current_level = "mundo_1"
	next_level = "mundo_2"
	get_tree().change_scene_to_file("res://scenes/mundo_1.tscn")

func pierde_juego() -> void:
	kill_count = 0
	current_level = "menu_principal"
	next_level = "mundo_1"
	get_tree().change_scene_to_file("res://scenes/derrota.tscn")

func avanza_primer_nivel() -> void:
	if kill_count >= 3 and current_level == "mundo_1":
		current_level = next_level
		next_level = "mundo_3"
		get_tree().change_scene_to_file("res://scenes/victoria.tscn")

func avanza_segundo_nivel() -> void:
	if kill_count >= 7 and current_level == "mundo_2":
		current_level = next_level
		next_level = "menu_principal"
		get_tree().change_scene_to_file("res://scenes/victoria.tscn")

func avanza_tercer_nivel() -> void:
	if kill_count >= 13 and current_level == "mundo_3":
		current_level = next_level
		next_level = "mundo_1"
		get_tree().change_scene_to_file("res://scenes/victoria.tscn")

func derrota() -> void:
	kill_count = 0
	get_tree().change_scene_to_file("res://scenes/menú_principal.tscn")
