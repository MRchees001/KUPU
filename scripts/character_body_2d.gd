extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var jup_buffer: Timer = $JupBuffer

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
const acceleration = 0.2
var vie_max = 5

func _physics_process(delta: float) -> void:
	if NewScript.vie == 0:
		get_tree().change_scene_to_file("res://scenes/lose_screen.tscn")
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump"):
		jup_buffer.start()
	
	if is_on_floor() and !jup_buffer.is_stopped():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("left", "right")
	if direction != 0:
		animated_sprite_2d.flip_h = (direction == -1)

	velocity.x = lerp(velocity.x, direction * SPEED, acceleration)

	move_and_slide()
