extends Area3D

var q = false
# Called when the node enters the scene tree for the first time.


func _on_area_entered(area: Area3D) -> void:
	q = true
	Global.q = true



func _on_area_exited(area: Area3D) -> void:
	q = false
	Global.q = false

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("inter") and q == true:
		Global.quest = true
		Global.r = true
