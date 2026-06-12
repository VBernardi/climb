extends RigidBody3D

@onready var effect = preload("res://scenes/explosion.tscn")

var r

func _ready() -> void:
	r = randi()%150 + 100
	linear_velocity = Vector3(0, r, 0)
	rotation = Vector3( randf()*25, 0, randf()*25)

func _process(delta: float) -> void:	
	if linear_velocity.length() < 1:
		
		var obj = effect.instantiate()
		obj.global_position = global_position
		get_parent().add_child(obj)
		
		var exp = obj.get_node("explosion")
		exp.one_shot = true
		exp.scale = Vector3(50, 50, 50)
		exp.amount = 1500
		exp.lifetime = randf_range(3.0, 6.0)
		
		var mat = exp.process_material.duplicate()
		# random colors
		mat.color_ramp = mat.color_ramp.duplicate()
		mat.color_ramp.gradient = mat.color_ramp.gradient.duplicate()
		mat.color_ramp.gradient.set_color(0,  Color(randf(), randf(), randf()) )
		exp.process_material = mat
		
		#gravity based on 'r'
		mat.gravity = Vector3( 0, -9.5 + ( r/60 ), 0)
		
		queue_free()
		
