extends CharacterBody3D
@onready var label: Label = $Sprite3D/SubViewport/Label
@onready var anim_player: AnimationPlayer = $AnimationPlayer
@onready var instrument: CSGBox3D = $instrument
@onready var audio: AudioStreamPlayer3D = $audio
@onready var audio_v2: AudioStreamPlayer3D = $audiov2
@onready var audio_loop: AudioStreamPlayer3D = $audio_loop

@export var is_lone_musician:bool = false 
var speed_given: bool = false
var has_started : bool = false

var dialog_ind = 0
var dialog = [ 	"ELLE EST SYMPA \nCETTE MONTAGNE",
				"AH TU MONTES PAR LA ?\n QUELLE IDEE",
				"C'EST BIEN PLUS SYMPA \nDE CONTINUER PAR LA\nTU DEVRAIS ESSAYER",
				"JE VAIS ME POSER \nUN MOMENT \nPOUR SOUFFLER UN PEU",
				"OH \nTU ES REVENU",
				"SUIS MOI"
]
var player : CharacterBody3D
var can_show_the_way : bool = false
var say_follow_me : bool = false

var player_near:bool = false # special pour eviter les pb


func _process(delta: float) -> void:
	if Input.is_action_just_pressed("clic_gauche") and not is_lone_musician and player_near:
		if can_show_the_way:
			if dialog_ind < 6	:
				label.text = dialog[ dialog_ind ]
				dialog_ind += 1
			if dialog_ind == 6	:
				say_follow_me = true
				
		if dialog_ind < 4:
			label.text = dialog[ dialog_ind ]
			dialog_ind += 1
		if dialog_ind == 4:
			await get_tree().create_timer(3).timeout
			play_musique()
	
	if is_lone_musician and Sauvegarde.know_the_way and not has_started:	
		has_started = true
		if not Sauvegarde.has_restarted and not Sauvegarde.is_in_menu:
			await get_tree().create_timer(60).timeout
		play_musique()
		anim_player.play("musique")
		instrument.visible = true
		
func play_musique():
	if not is_lone_musician:
		audio.play()
	else:
		audio_loop.volume_db = 10
		audio_loop.play()
	label.text = "..."
	await get_tree().create_timer(1).timeout	
	anim_player.play("musique")
	instrument.visible = true

func stop_musique():
	audio.stop()
	
func _on_area_3d_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		player = body
		body.is_in_dialog = true
		player_near = true

func _on_area_3d_body_exited(body: Node3D) -> void:
	if body.is_in_group("player"):
		body.is_in_dialog = false
		player_near = false


func _on_area_speed_body_entered(body: Node3D) -> void:
	if body.is_in_group("player") and body.know_the_way and is_lone_musician and not speed_given:
		body.add_speed()
		speed_given = true
