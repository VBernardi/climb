extends CharacterBody3D

func _physics_process(delta: float) -> void:
	if global_position.y > 0.3:
		global_position.y -= delta * 17
