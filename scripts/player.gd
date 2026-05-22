extends CharacterBody3D


const SPEED = 5.0
const JUMP_VELOCITY = 4.5

@onready var arm: Node3D = $arm
@onready var ray_cast: RayCast3D = $arm/RayCast3D

var pitch = 0.0
var near_prise : bool = false
var prise : Node3D
var is_holding : bool = false
var near_bord : bool = false 
var bord : Node3D
var is_in_dialog : bool = false

var target_position

func _ready():
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	target_position = global_position
	
func _input(event):
	if event is InputEventMouseMotion:
		# Rotation horizontale du personnage
		rotate_y(-event.relative.x * 0.002)

		pitch -= event.relative.y * 0.002
		pitch = clamp(pitch, deg_to_rad(-80), deg_to_rad(80))

		arm.rotation.x = pitch
	elif Input.is_action_just_pressed("ui_mol_haut"):
		if not is_holding:	
			var dir = -transform.basis.z
			dir = dir.normalized()
			target_position += dir

	elif Input.is_action_just_pressed("ui_cancel"):
		Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	
	elif Input.is_action_just_pressed("clic_gauche") :
		if not is_in_dialog:
			if not near_bord :
				if near_prise :
					is_holding = true
					global_position = prise.global_position
			else: # bord
				global_position = bord.global_position
				target_position = global_position
				is_holding = false
			
			
	elif Input.is_action_just_pressed("clic_droite"):
		is_holding = false

		
func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor() and not is_holding:
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	#var input_dir := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	#var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	#if direction:
		#velocity.x = direction.x * SPEED
		#velocity.z = direction.z * SPEED
	#else:
		#velocity.x = move_toward(velocity.x, 0, SPEED)
		#velocity.z = move_toward(velocity.z, 0, SPEED)
	
	if not is_holding:
		var direction = target_position - global_position
		if direction.length() > 0.05:
			var horizontal = direction.normalized() * 15
			velocity.x = horizontal.x
			velocity.z = horizontal.z
		else:
			velocity.x = 0
			velocity.z = 0
			target_position = global_position
	else: # au cas ou
		velocity.x = 0
		velocity.z = 0
		
	
	if ray_cast.is_colliding():
		if ray_cast.get_collider().is_in_group("prise"):
			var body = ray_cast.get_collider().get_parent()
			near_prise = true
			prise = body.get_node("center")
			body.get_node("yellowcircle").visible = true

	move_and_slide()


func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("prise"):
		near_prise = false
		body.get_parent().get_node("yellowcircle").visible = false
