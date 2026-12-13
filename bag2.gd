extends Area3D

@onready var g = $ghost
# Called when the node enters the scene tree for the first time.
var en = false
var t = false
@onready var a = $AudioStreamPlayer
# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_area_entered(area: Area3D) -> void:
	en = true
	if not t:
		g.show()
		a.play()



func _on_area_exited(area: Area3D) -> void:
	en = false
	t = true
	await get_tree().create_timer(5).timeout
	g.hide()
	

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("inter") and en == true and Global.quest == true:
		queue_free()
		Global.score +=1

func _process(delta: float) -> void:
	visible = Global.quest
	set_collision_layer_value(2, Global.quest)
