extends Node2D
@onready var label: Label = $Label
@onready var label_2: Label = $Label2

func _ready() -> void:
	if Global.current_level == "mundo_2":
		label.text = "Siguiente nivel?"
		label_2.text = "Damage up!"
	elif Global.current_level == "mundo_3":
		label.text = "Siguiente nivel?"
		label_2.text = "Damage up!"
	elif Global.current_level == "menu_principal":
		label.text = "Victoria!"
		label_2.text = ""

func _on_button_pressed() -> void:
	if Global.current_level == "mundo_2":
		get_tree().change_scene_to_file("res://scenes/mundo_2.tscn")
	elif Global.current_level == "mundo_3":
		get_tree().change_scene_to_file("res://scenes/mundo_3.tscn")
	elif Global.current_level == "menu_principal":
		get_tree().change_scene_to_file("res://scenes/menú_principal.tscn")
