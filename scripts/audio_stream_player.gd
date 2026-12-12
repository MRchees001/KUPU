extends AudioStreamPlayer
@onready var audio_stream_player_2: AudioStreamPlayer = $"../AudioStreamPlayer2"
@onready var timer: Timer = $"../Timer"


func _on_finished() -> void:
	audio_stream_player_2.play()
	audio_stream_player_2.pitch_scale = 1.2
	NewScript.max_laser = 10
	timer.wait_time = 0.05
