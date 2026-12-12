extends Control


func _on_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/test_map.tscn")
	NewScript.current_key = 0
	NewScript.key_in_game = 0
	NewScript.vie = 5
	NewScript.number_laser = 0
	NewScript.max_laser = 3


func _on_button_2_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/TrueGamer.tscn")
	NewScript.current_key = 0
	NewScript.vie = 5
	NewScript.number_laser = 0
	NewScript.key_in_game = 0
	NewScript.max_laser = 3

func _on_button_3_pressed() -> void:
	get_tree().quit()
