extends CharacterBody3D
@onready var label: Label = $Sprite3D/SubViewport/Label

var dialog_ind = 0
var dialog = [  "TU MONTE LA HAUT ?",
				"QUEL IDEE, \nPOURQUOI ?",
				"BHA \n TU AS L'AIR DETERMINE \nTIENS PRENDS CA",
				"BONNE CONTINUATION\n JE SUPPOSE"
]
var player : CharacterBody3D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("clic_gauche") and player and player.is_in_dialog:
		if dialog_ind < 4:
			label.text = dialog[ dialog_ind ]
			dialog_ind += 1
	
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		body.is_in_dialog = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.is_in_dialog = false
