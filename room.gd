extends Area3D

@export var mark: Marker3D
@onready var c = $"../CharacterBody3D"
# Called when the node enters the scene tree for the first time.
var en = false


func _on_area_entered(area: Area3D) -> void:
	en = true

# Called every frame. 'delta' is the elapsed time since the previous frame.


func _on_area_exited(area: Area3D) -> void:
	en = false

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("inter") and en == true and Global.gs == true:
		c.global_position = mark.global_position


func _process(delta: float) -> void:
	visible = Global.gs
	set_collision_layer_value(2, Global.gs)
