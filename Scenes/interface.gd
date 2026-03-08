extends CanvasLayer

class_name Interface
@onready var label_point = $MarginContainer/LabelPoint
@onready var fin_du_jeu = $"MarginContainer/Fin du jeu"

func _ready():
	label_point.text = "%d" % 0

func update_points(points: int):
	label_point.text = "%d" % points

func on_game_over():
	fin_du_jeu.visible = true

func _on_button_pressed():
	get_tree().reload_current_scene()
	
