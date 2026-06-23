extends CharacterBody3D
@onready var label: Label = $Sprite3D/SubViewport/Label

func _ready() -> void:
	label.text = Sauvegarde.get_text("trait_hi")

func _physics_process(delta: float) -> void:
	if global_position.y > 1:
		global_position.y -= delta * 17
