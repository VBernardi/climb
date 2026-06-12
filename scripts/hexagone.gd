extends CharacterBody3D
@onready var label: Label = $Sprite3D/SubViewport/Label
@onready var triangle: CharacterBody3D = $"../3/Path3D/PathFollow3D/triangle"

var dialog_ind = 0
var dialog = [ 	"TU ES ARRIVE JUSQU'ICI!",
				"AS TOI LA GLOIRE \nET LA RICHESSE",
				"PROFITE DE CET ENDROIT \nPRIVILEGIE",
				"VA DONC VOIR \nTES NOUVEAUX AMIS"
]
var player : CharacterBody3D

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("clic_gauche") and player and player.is_in_dialog:
		if dialog_ind < 4:
			label.text = dialog[ dialog_ind ]
			dialog_ind += 1
		if dialog_ind == 4:
			triangle.can_show_the_way = true
			dialog_ind += 1
			await get_tree().create_timer(1).timeout
			triangle.audio.volume_db += 3
			await get_tree().create_timer(2).timeout
			triangle.audio.volume_db += 3
			await get_tree().create_timer(3).timeout
			triangle.audio.volume_db += 3
	
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		body.is_in_dialog = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.is_in_dialog = false
