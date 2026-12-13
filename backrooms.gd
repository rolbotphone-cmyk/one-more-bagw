extends Area3D


# Called when the node enters the scene tree for the first time.


var en = false

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_area_entered(area: Area3D) -> void:
	en = true



func _on_area_exited(area: Area3D) -> void:
	en = false

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("inter") and en == true and Global.key == true:
		get_tree().change_scene_to_file("res://bacroom.tscn")

func _process(delta: float) -> void:
	visible = Global.key
	set_collision_layer_value(2, Global.key)
