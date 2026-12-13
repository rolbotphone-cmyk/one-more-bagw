extends Area3D


# Called when the node enters the scene tree for the first time.



func _on_area_entered(area: Area3D) -> void:
	Global.e = true



func _on_area_exited(area: Area3D) -> void:
	Global.e = false
