extends Node3D

@onready var spot_light: SpotLight3D = $BOX/lumiere/CSGBox3D2/SpotLight3D
@onready var timer: Timer = $Timer
@onready var camera: Camera3D = $Camera3D

@onready var camera_ktw: Camera3D = $Camera3D_KTW
@onready var box: Node3D = $BOX

@onready var credit: Button = $Credit

var cible_rot_y
var cible_rot_x

func _ready() -> void:
	Sauvegarde.is_in_menu = true
	
	if not Sauvegarde.know_the_way:
		camera.make_current()
		cible_rot_y = deg_to_rad( 147.8 )
		cible_rot_x = deg_to_rad( -6.1 )
	else:
		camera_ktw.make_current()
		credit.queue_free()
		box.queue_free()
	

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file( "res://scenes/main.scn" )
	Sauvegarde.is_in_menu = false

func _on_quit_pressed() -> void:
	get_tree().quit()

func _physics_process(delta: float) -> void:
	if not Sauvegarde.know_the_way:
		camera.rotation.y = lerp_angle(camera.rotation.y, cible_rot_y, 3 * delta)
		camera.rotation.x = lerp_angle(camera.rotation.x, cible_rot_x, 3 * delta)

func _on_credit_pressed() -> void:
	cible_rot_y = deg_to_rad(100)
	cible_rot_x = deg_to_rad(16)
	credit.queue_free()
	
