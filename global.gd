extends Node


# Called when the node enters the scene tree for the first time.
var score = 0
var quest = false
var q = false
var e = false
var i = 0
var block = false
var r = false
var gs = false
var key = false
var end1 = false
var t = false
func _process(_delta: float) -> void:
	if r == true:
		if Input.is_action_just_pressed("inter") and q:
			if i <= 1:
				i += 1
			elif block == true:
				i += 1
	if score == 10:
		gs = true
		block = true
	if score == 11 and not t:
		t = true
		end1 = true
		await get_tree().create_timer(5).timeout
		get_tree().change_scene_to_file("res://end1.tscn")


func reset():
	score = 0
	quest = false
	e = false
	i = 0
	block = false
	r = false
	gs = false
	key = false
	end1 = false
	t = false
