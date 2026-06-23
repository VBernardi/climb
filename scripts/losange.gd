extends CharacterBody3D
@onready var label: Label = $Sprite3D/SubViewport/Label

var dialog_ind = 0
var dialog = []
var player : CharacterBody3D
var player_near : bool = false

func _ready() -> void:
	label.text = Sauvegarde.get_text("losange_hi")
	var l = Sauvegarde.get_text("losange")
	dialog = [ l["1"], l["2"], l["3"], l["4"] ]

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("clic_gauche") and player and player_near:
		if dialog_ind < 4:
			label.text = dialog[ dialog_ind ]
			dialog_ind += 1
		if dialog_ind == 3:
			player.has_picot = true
			player.nb_picot = player.nb_picot_max
			player.label_picot.text = str(player.nb_picot)
			
		if dialog_ind == 4:
			player.sprite_tuto.visible = true
			player.label_tuto.text = Sauvegarde.get_text("tuto_2")
			dialog_ind += 1


	
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		body.is_in_dialog = true
		player_near = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.is_in_dialog = false
		player_near = false
