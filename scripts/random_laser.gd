extends Node2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $Area2D/CollisionShape2D
@onready var timer: Timer = $Timer

func _ready():
	var type = randi_range(1, 5)
	collision_shape_2d.disabled = true
	
	if type == 1:
		animated_sprite_2d.play("T1")
	elif type == 2:
		animated_sprite_2d.play("T2")
	elif type == 3:
		animated_sprite_2d.play("T3")
	elif type == 4:
		animated_sprite_2d.play("T4")
	else:
		animated_sprite_2d.play("T5")



func _on_timer_timeout() -> void:
	queue_free()
	NewScript.number_laser = NewScript.number_laser - 1


func _on_animated_sprite_2d_animation_finished() -> void:
	var tween = create_tween()
	collision_shape_2d.disabled = false
	if animated_sprite_2d.animation == "T1":
		animated_sprite_2d.play("T1T")
		timer.start()
		tween.tween_property(collision_shape_2d, "scale", Vector2(4,4), 0)

	elif animated_sprite_2d.animation == "T2":
		animated_sprite_2d.play("T2T")
		timer.start()
		tween.tween_property(collision_shape_2d, "scale", Vector2(25,4), 0)

	elif animated_sprite_2d.animation == "T3":
		animated_sprite_2d.play("T3T")
		timer.start()
		tween.tween_property(collision_shape_2d, "scale", Vector2(4,25), 0)

	elif animated_sprite_2d.animation == "T4":
		animated_sprite_2d.play("T4T")
		timer.start()
		tween.tween_property(collision_shape_2d, "scale", Vector2(10,5), 0)

	else:
		animated_sprite_2d.play("T5T")
		timer.start()
		tween.tween_property(collision_shape_2d, "scale", Vector2(5,10), 0)


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		NewScript.vie = NewScript.vie - 1
		_on_timer_timeout()
		Camera2d.screen_shake(8, 0.5)
		print(NewScript.vie)
