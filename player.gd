extends CharacterBody3D


var SPEED = 5.0
const JUMP_VELOCITY = 4.5
var sens = 0.01
@onready var player: CharacterBody3D = $"."
@onready var cam: Node3D = $Node3D
@onready var an = $AnimationPlayer
@onready var sp = $Sprite3D
var t = false 
var t1 = false 

func _ready() -> void:
	Input.mouse_mode = 2

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if Global.end1 == true and not t:
		t = true
		sp.show()
		an.play("tele")
		await get_tree().create_timer(5).timeout
	# Handle jump.
	if Input.is_action_just_pressed("esc"):
		if t1 == false:
			Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
			t1 = true
		else:
			t1 = false
			Input.mouse_mode = 2
	
	
	
	if Input.is_action_pressed("shift"):
		SPEED = 10
	else:
		SPEED = 5
	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("a", "d", "w", "s")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)

	move_and_slide()


func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		var relative = event.relative * sens
		player.rotate_y(-relative.x)
		cam.rotate_x(-relative.y)
		cam.rotation.x = clamp(cam.rotation.x, deg_to_rad(-89), deg_to_rad(89))
