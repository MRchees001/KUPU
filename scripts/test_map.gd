extends Node2D

@onready var l_timer: Timer = $LTimer
@onready var timer_k: Timer = $TimerK
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

@export var Point1: Vector2 = Vector2(-200,-110)
@export var Point2: Vector2 = Vector2(240,210)

@onready var add = preload("res://scenes/ad.tscn")
@onready var RLaser = preload("res://scenes/random_laser.tscn")
@onready var Keys = preload("res://scenes/key.tscn")


func get_random_point_inside(p1: Vector2, p2: Vector2):
	var x_value: float = randf_range(p1.x, p2.x)
	var y_value: float = randf_range(p1.y, p2.y)
	var random_point_inside: Vector2 = Vector2(x_value, y_value)
	return(random_point_inside)

func get_random_point_key(p1: Vector2, p2: Vector2):
	var point1: float = randf_range(p1.x, p2.x)
	var point2: float = randf_range(p1.y, p2.y)
	var random_point_key: Vector2 = Vector2(point1, point2)
	return(random_point_key)

func get_random_point(p1: Vector2, p2: Vector2):
	var pX: float = randf_range(p1.x, p2.x)
	var pY: float = randf_range(p1.y, p2.y)
	var random_point: Vector2 = Vector2(pX, pY)
	return(random_point)


func _ready() -> void:
	randomize()


func _physics_process(delta: float) -> void:
	if NewScript.current_key >= NewScript.key_need:
		get_tree().change_scene_to_file("res://scenes/win_screen.tscn")
	
	if NewScript.current_key <= 4:
		animated_sprite_2d.play("Starte")
	elif NewScript.current_key >= 8:
		animated_sprite_2d.play("Void")
	elif NewScript.current_key >= 5:
		animated_sprite_2d.play("Glitche")

func spawn_ad():
	var ad = add.instantiate()
	add_child(ad)
	var spawn_location:Vector2 = get_random_point_inside(Point1, Point2)
	ad.set_position(spawn_location)

func spawn_key():
	var key = Keys.instantiate()
	add_child(key)
	var spawn_location:Vector2 = get_random_point_inside(Point1, Point2)
	key.set_position(spawn_location)
	NewScript.key_in_game = NewScript.key_in_game + 1

func spawn_laser():
	var laser = RLaser.instantiate()
	add_child(laser)
	var spawn:Vector2 = get_random_point(Point1, Point2)
	laser.set_position(spawn)
	NewScript.number_laser = NewScript.number_laser + 1


func _on_timer_timeout() -> void:
	spawn_ad()


func _on_l_timer_timeout() -> void:
	if NewScript.number_laser == NewScript.max_laser:
		l_timer.start()
	else:
		spawn_laser()


func _on_timer_k_timeout() -> void:
	if NewScript.key_in_game == NewScript.key_max_in_game:
		timer_k.start()
	else:
		spawn_key()
