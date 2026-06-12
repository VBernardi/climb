extends CharacterBody3D


var SPEED = 30
var JUMP_VELOCITY = 20

@onready var body: CSGBox3D = $body

@onready var arm: Node3D = $arm

@onready var moving_part: Node3D = $arm/moving_part
@onready var spring_arm: SpringArm3D = $arm/SpringArm3D
@onready var camera: Camera3D = $arm/SpringArm3D/Camera3D

@onready var arm_mesh: CSGBox3D = $arm/moving_part/arm_mesh
@onready var ray_cast: RayCast3D = $arm/moving_part/RayCast3D
@onready var area_3d: Area3D = $arm/moving_part/Area3D
@onready var marker_picot: Marker3D = $arm/moving_part/CSGSphere3D/Marker3D
@onready var ray_cast_picot: RayCast3D = $arm/moving_part/RayCast3D_picot

@onready var label_picot: Label = $ControlPicot/Label
@onready var sprite_tuto: Sprite3D = $SpriteTuto
@onready var label_tuto: Label = $SpriteTuto/SubViewport/Label

@onready var audio_v2: AudioStreamPlayer3D = $Audio_MusiqueV2
@onready var audio_footstep: AudioStreamPlayer3D = $Audio_Footstep
var footstep_sounds: Array[AudioStream] = [
	preload("res://audio/Footsteps/stone_step_1.wav"),
	preload("res://audio/Footsteps/stone_step_2.wav"),
	preload("res://audio/Footsteps/stone_step_3.wav"),
	preload("res://audio/Footsteps/stone_step_4.wav")
]
var footstep_timer: float = 0.0
const FOOTSTEP_DELAY: float = 0.15

@onready var audio_prise: AudioStreamPlayer3D = $AudioPrise
var prise_sounds: Array[AudioStream] = [
	preload("res://audio/Prise/grass_step_1.wav"),
	preload("res://audio/Prise/grass_step_2.wav"),
	preload("res://audio/Prise/grass_step_3.wav"),
	preload("res://audio/Prise/grass_step_4.wav"),
	preload("res://audio/Prise/wood_step_1.wav"),
	preload("res://audio/Prise/wood_step_2.wav"),
	preload("res://audio/Prise/wood_step_3.wav"),
	preload("res://audio/Prise/wood_step_4.wav")
]

var was_falling: bool = false

@onready var pause: Control = $"../pause"

@onready var picot = preload("res://scenes/grip.tscn")

var pitch = 0.0
var near_prise : bool = false
var prise : Node3D
var is_holding : bool = false
var near_bord : bool = false 
var bord : Node3D
var is_in_dialog : bool = false
var has_picot : bool = false
var nb_picot : int = 0
var nb_picot_max : int = 3
var can_play : bool = true
var know_the_way:bool = false

var one_time : bool = true

var target_position

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	target_position = global_position
	
	label_picot.text = ""
	if Sauvegarde.know_the_way:
		know_the_way = true
		sprite_tuto.visible = false
	
func _input(event):
	if can_play:
		
		if event is InputEventMouseMotion:
			if is_holding:
				# Déplacement du bras
				var y = moving_part.position.y - event.relative.y * 0.01
				var x = moving_part.position.x + event.relative.x * 0.01
				if y < 4 and y > -3.2:
					moving_part.position.y = y
				if x > -4 and x < 4:
					moving_part.position.x = x		
			
				# rotation ( effet visuel )
				var rot_y = arm_mesh.rotation.y - event.relative.x * 0.003
				var rot_x = arm_mesh.rotation.x - event.relative.y * 0.002
				
				if rot_y < 1 and rot_y > -1:
					arm_mesh.rotation.y = rot_y
				if rot_x > 0.6 and rot_x < 1.3:
					arm_mesh.rotation.x = rot_x
				
			else:
			 	#Rotation personnage
				#rotate_y(-event.relative.x * 0.002)
#
				#pitch -= event.relative.y * 0.002
				#pitch = clamp(pitch, deg_to_rad(-80), deg_to_rad(80))
#
				#arm.rotation.x = pitch
				pass
				
		elif Input.is_action_just_pressed("ui_mol_haut"):
			if not is_holding:	
				var dir = -transform.basis.z
				dir = dir.normalized()
				target_position += dir
		
		elif Input.is_action_just_pressed("clic_gauche") and not know_the_way:
			if not is_in_dialog:
				if not near_bord :
					if near_prise :
						sprite_tuto.visible = false
						hold_activate()
						
				else: # bord
					global_position = bord.global_position
					target_position = global_position
					hold_deactivate()
					if has_picot:
						nb_picot = nb_picot_max
						label_picot.text = str(nb_picot)
				
		elif Input.is_action_just_pressed("clic_droite"):
			if has_picot and nb_picot > 0:
				if ray_cast_picot.is_colliding():
					play_random_prise_sound( [0.85, 1.15], 1)
					
					var picot = picot.instantiate()
					picot.global_position = marker_picot.global_position
					picot.rotation.y = deg_to_rad(-90)
					get_tree().current_scene.add_child(picot)
					
					nb_picot -= 1
					label_picot.text = str(nb_picot)
					
		elif Input.is_action_just_pressed("clic_molette"):
			if is_holding:
				hold_deactivate()
		
		elif Input.is_action_just_pressed("ui_cancel"):
			if !get_tree().paused:
				pause.pause()
			else:
				pause.resume()
					
		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and not is_holding:
		if not know_the_way:
			velocity += get_gravity() * delta
			was_falling = true
		else:
			velocity += ( get_gravity() - Vector3(0, 2, 0) ) * delta
	else:
		if was_falling:
			was_falling = false
			play_random_footstep( [0.55, 0.65] )
	if know_the_way:
		var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
		var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
		if direction:
			if one_time:
				one_time = false
				await get_tree().create_timer(2).timeout
				sprite_tuto.visible = false
				label_picot.text = ""
				
			velocity.x = direction.x * SPEED
			velocity.z = direction.z * SPEED
		else:
			velocity.x = 0
			velocity.z = 0
			
		if Input.is_action_just_pressed("ui_accept") and is_on_floor():
			velocity.y = JUMP_VELOCITY
	
	else:
		var pos_flat = Vector3(global_position.x, 0, global_position.z)
		var target_flat = Vector3(target_position.x, 0, target_position.z)
		
		var distance = 0.0
		if is_holding:
			distance = global_position.distance_to(target_position)
		else:
			distance = pos_flat.distance_to(target_flat)

		if distance > 0.2:
			var dir = Vector3.ZERO
			
			if is_holding:
				dir = (target_position - global_position).normalized() * 15
				velocity.y = dir.y
			else:
				dir = (target_flat - pos_flat).normalized() * 15
				
			velocity.x = dir.x
			velocity.z = dir.z
		else:
			if is_holding:
				velocity = Vector3.ZERO
				global_position = target_position 
			else:
				global_position.x = target_position.x
				global_position.z = target_position.z
				
			velocity.x = 0
			velocity.z = 0
	
	# footstep sounds
	if is_on_floor() and Vector2(velocity.x, velocity.z).length() > 0.5:
		footstep_timer -= delta
		
		if footstep_timer <= 0.0:
			play_random_footstep()
			footstep_timer = FOOTSTEP_DELAY
	else:
		footstep_timer = 0.0	
	
	if not know_the_way and ray_cast.is_colliding() :
		if ray_cast.get_collider()!=null and ray_cast.get_collider().is_in_group("prise"):
			var body = ray_cast.get_collider().get_parent()
			near_prise = true
			prise = body.get_node("center")
			body.get_node("yellowcircle").visible = true

	move_and_slide()
	
	if is_on_wall() and not is_holding:
		target_position.x = global_position.x
		target_position.z = global_position.z


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("prise"):
		near_prise = false
		body.get_parent().get_node("yellowcircle").visible = false
		
		
func hold_activate():
	is_holding = true
	arm_mesh.visible = true
	target_position = prise.global_position
	ray_cast.position.x = 0.616
	area_3d.position.x = 0.616
	
	rotation.y = deg_to_rad(90)
	arm.rotation.x = 0
	spring_arm.global_rotation.x = deg_to_rad(10)
	
	play_random_prise_sound()

func hold_deactivate():
	is_holding = false
	arm_mesh.visible = false
	# reset positions
	moving_part.position = Vector3.ZERO
	moving_part.rotation = Vector3.ZERO
	ray_cast.position.x = 0.014
	area_3d.position.x = 0.014
	
	arm_mesh.rotation.x = deg_to_rad(60.1)
	spring_arm.global_rotation.x -= deg_to_rad(10)
	

func play_musique():
	audio_v2.play()

func play_random_footstep( pitch=[0.85, 1.15] ) -> void:
	var random_index = randi() % footstep_sounds.size()
	audio_footstep.stream = footstep_sounds[random_index]
	
	audio_footstep.pitch_scale = randf_range( pitch[0], pitch[1] )
	audio_footstep.play()

func play_random_prise_sound( pitch=[0.85, 1.15], type=0 ) -> void:
	# type is either 0 for holding or 1 for placing a prise 
	var random_index
	if type == 0:
		random_index = randi() % 4
	else:
		random_index = randi()%4 + 4
	audio_prise.stream = prise_sounds[random_index]
	
	audio_prise.pitch_scale = randf_range( pitch[0], pitch[1] )
	audio_prise.play()

func add_speed():
	SPEED += 50
	JUMP_VELOCITY += 20
