extends Node3D

@onready var trait_scene = preload("res://scenes/trait_chute.tscn")
@export var zone_size: Vector3 = Vector3(20, 100, 15)

func _ready() -> void:
	pass
	
func _process(delta: float) -> void:
	pass

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		print("mort")
		body.can_play = false
		body.body.rotation.x = deg_to_rad(90)
		body.velocity = Vector3.ZERO
		
		for i in range(20):
			await get_tree().create_timer( randi()%4 +1 ).timeout
			spawn_random()
		

func spawn_random():
	var obj = trait_scene.instantiate()
	var random_pos = Vector3(
		randf_range(
			global_position.x - zone_size.x / 2,
			global_position.x + zone_size.x / 2
		),

		randf_range(
			global_position.y - zone_size.y / 2,
			global_position.y + zone_size.y / 2
		),

		randf_range(
			global_position.z - zone_size.z / 2,
			global_position.z + zone_size.z / 2
		)
	)
	obj.global_position = random_pos
	obj.rotation = Vector3(
		randf() * TAU,
		randf() * TAU,
		randf() * TAU
	)
	get_tree().current_scene.add_child(obj)
		
