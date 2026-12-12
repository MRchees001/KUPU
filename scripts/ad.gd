extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D

func _ready():
	var animation = randi_range(1, 4)
	if animation == 1:
		animated_sprite_2d.play("ad1")
	elif animation == 2:
		animated_sprite_2d.play("ad2")
	elif animation == 3:
		animated_sprite_2d.play("ad3")
	else:
		animated_sprite_2d.play("ad4")
	
	var tween = create_tween()
	if animation == 1:
		tween.tween_property(collision_shape_2d, "scale", Vector2(12,5), 0.1)
	elif animation == 2:
		tween.tween_property(collision_shape_2d, "scale", Vector2(10,25), 0.1)
	elif animation == 3:
		tween.tween_property(collision_shape_2d, "scale", Vector2(25,10), 0.1)
	else:
		tween.tween_property(collision_shape_2d, "scale", Vector2(10,10), 0.1)


func _physics_process(delta: float) -> void:
	if Input.is_action_pressed("test2"):
		queue_free()
		


func _on_area_2d_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT and event.pressed:
			get_viewport().set_input_as_handled()
			queue_free()
