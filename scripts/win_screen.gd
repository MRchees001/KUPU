extends Node2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var button: Button = $Button


func _on_animated_sprite_2d_animation_finished() -> void:
	if animated_sprite_2d.animation == "default":
		button.visible = true


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/menu.tscn")
