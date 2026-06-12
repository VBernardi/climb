extends Node3D

@onready var timer: Timer = $Timer
@onready var spot_light: SpotLight3D = $CSGBox3D2/SpotLight3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_timer_timeout() -> void:
	spot_light.visible = false
	await get_tree().create_timer( randf() ).timeout
	spot_light.visible = true
	
	timer.wait_time = randf_range(3.0, 6.0)
