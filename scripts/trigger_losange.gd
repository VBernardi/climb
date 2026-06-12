extends Node3D
@onready var box: Node3D = $"../BOX"

@onready var area_3d_trigger: Area3D = $Area3DTrigger
@onready var losange: CharacterBody3D = $losange
@onready var path_follow_losange: PathFollow3D = $Path3D/PathFollow3D

@onready var triangle: CharacterBody3D = $"../3/Path3D/PathFollow3D/triangle"
@onready var path_follow_triangle: PathFollow3D = $"../3/Path3D/PathFollow3D"

@onready var path_follow_bar: PathFollow3D = $Path3D2/PathFollow3D

@onready var player: CharacterBody3D = $"../Player"
@onready var firework_launcher: Node3D = $"../fireworkLauncher"

var losange_spawn : bool = false
var triangle_spawn : bool = false
var bar_fall : bool = false
var one_time : bool = true

func _ready() -> void:
	remove_child( losange )
	
	if Sauvegarde.know_the_way:
		box.queue_free()
		await get_tree().create_timer(14.5).timeout
		firework_launcher.timer.start()

func _process(delta: float) -> void:
	if triangle.say_follow_me:
		triangle_spawn = false
		if path_follow_triangle.progress_ratio == 100:
			triangle.say_follow_me = false
		path_follow_triangle.progress += delta * 4
		if one_time:
			one_time = false
			await get_tree().create_timer(1).timeout
			triangle.stop_musique()
			player.play_musique()
			await get_tree().create_timer(1).timeout
			box.queue_free()
			
			await get_tree().create_timer(3).timeout
			player.know_the_way = true
			Sauvegarde.know_the_way = true
			player.sprite_tuto.visible = true
			player.label_tuto.text = 	"Z pour Avancer, Q pour aller à Gauche, S pour Reculer, \n
										D pour aller à Droite, Espace pour Sauter"
			await get_tree().create_timer(14.5).timeout
			firework_launcher.timer.start()
			
	if losange_spawn:
		path_follow_losange.progress += delta * 4
	if triangle_spawn  and  path_follow_triangle.progress<11.7:
		path_follow_triangle.progress += delta * 4
	if bar_fall :
		path_follow_bar.progress += delta * 8
		

func _on_area_3d_trigger_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		losange_spawn = true
		area_3d_trigger.queue_free()
		await get_tree().create_timer(3).timeout
		bar_fall = true
		body.play_random_prise_sound( [0.45, 0.55] )
		body.hold_deactivate()

func _on_area_3d_triangle_body_entered(body: Node3D) -> void:
	if body.is_in_group("player"):
		triangle_spawn = true
