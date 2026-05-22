extends Node3D

@onready var area_3d_trigger: Area3D = $Area3DTrigger
@onready var losange: CharacterBody3D = $losange


func _ready() -> void:
	remove_child( losange )

func _on_area_3d_trigger_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		add_child( losange )
		body.is_holding = false
		body.target_position = area_3d_trigger.global_position
		area_3d_trigger.queue_free()
		
		
