extends Node2D


# Called when the node enters the scene tree for the first time.
@onready var b = $Button
@onready var b2 = $Button2


func _ready() -> void:
	b.pressed.connect(play)
	b2.pressed.connect(quit)
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE


func play():
	get_tree().change_scene_to_file("res://main.tscn")
	Global.reset()

func quit():
	Global.reset()
	get_tree().quit()
