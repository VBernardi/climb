extends Node3D
@onready var label1: Label = $trait/Sprite3D/SubViewport/Label
@onready var label2: Label = $trait2/Sprite3D/SubViewport/Label
@onready var label3: Label = $trait3/Sprite3D/SubViewport/Label
@onready var label4: Label = $trait4/Sprite3D/SubViewport/Label

var labels = []

var dialog_ind = 0
var dialog = [ ]
var player : CharacterBody3D

func _ready():
	labels = [ label1, label2, label3, label4 ]
	var l = Sauvegarde.get_text("trait")
	dialog = [ l["1"], l["2"]]
	for lab in labels:
		lab.text = Sauvegarde.get_text("trait_hi")

func _process(delta: float) -> void:
	if Input.is_action_just_pressed("clic_gauche") and player and player.is_in_dialog:
		if dialog_ind < 2:
			for l in labels:
				l.text = dialog[ dialog_ind ]
			dialog_ind += 1
	
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		body.is_in_dialog = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.is_in_dialog = false
