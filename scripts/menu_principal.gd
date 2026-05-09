extends Node2D

@onready var button: Button = $VBoxContainer/Button
@onready var button_2: Button = $VBoxContainer/Button2

func _ready() -> void:
	pass


func _on_button_pressed() -> void:
	if Global.current_level == "menu_principal":
		Global.inicia_juego()


func _on_button_2_pressed() -> void:
	get_tree().quit()
