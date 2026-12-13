extends StaticBody3D

@onready var h = $HOUSE
@onready var h2 = $house2
# Called when the node enters the scene tree for the first time.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Global.score == 10:
		h.hide()
		h2.show()
