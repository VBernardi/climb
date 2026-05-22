extends Node3D
@onready var grab: Marker3D = $grab

func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.near_bord = true
		body.bord = grab

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.near_bord = false
