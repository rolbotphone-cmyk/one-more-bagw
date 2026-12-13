extends Label

@onready var spr = $"../../Sprite2D"

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.quest == true:
		if Global.i == 1:
			spr.show()
			show()
			text = "Hey neighbor! Could you please pick up the trash bags?"
			await get_tree().create_timer(5).timeout
			hide()
			spr.hide()
		if Global.i == 2:
			spr.show()
			show()
			text = "Raccoons dragged them all over the yard. Thanks!"
			await get_tree().create_timer(5).timeout
			hide()
			spr.hide()
		if Global.i == 3: 
			spr.show()
			show()
			text = "Thanks enjoy prison."
			await get_tree().create_timer(5).timeout
			get_tree().change_scene_to_file("res://end2.tscn")
			hide()
			spr.hide()
