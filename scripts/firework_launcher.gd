extends Node3D

@onready var effect = preload("res://scenes/firework.tscn")
@onready var timer: Timer = $Timer

func _on_timer_timeout() -> void:
	timer.wait_time = randf_range(0.5, 1.0)
	var obj = effect.instantiate()
	obj.scale = Vector3(50, 50, 50)
	obj.global_position = global_position + Vector3( randf_range(-50, 50) , 0, randf_range(-800, 800) )
	get_parent().add_child(obj)
