extends SpringArm3D

@onready var player: CharacterBody3D = $"../.."

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if not player.is_holding  and  player.can_play:
			player.rotation.y -= event.relative.x * 0.005
			player.rotation.y = wrapf( player.rotation.y, 0.0, TAU ) 
			
			rotation.x -= event.relative.y * 0.005
			rotation.x = clamp( rotation.x, -PI/2, PI/4 )
