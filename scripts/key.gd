extends Node2D


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("player"):
		NewScript.key_in_game = NewScript.key_in_game - 1
		NewScript.current_key = NewScript.current_key + 1
		queue_free()
		print(NewScript.current_key)
