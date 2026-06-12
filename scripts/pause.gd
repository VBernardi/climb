extends Control
@onready var player: CharacterBody3D = $"../Player"

func _ready() -> void:
	hide()
	$AnimationPlayer.play("RESET")

func resume():
	get_tree().paused = false
	hide()
	Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)
	$AnimationPlayer.play_backwards("blur")

func pause():
	get_tree().paused = true
	show()
	Input.set_mouse_mode(Input.MOUSE_MODE_VISIBLE)
	$AnimationPlayer.play("blur")
			
func _on_resume_pressed() -> void:
	resume()

func _on_restart_pressed() -> void:
	resume()
	if player.know_the_way: 
		get_tree().reload_current_scene()
		Sauvegarde.know_the_way = true
		Sauvegarde.has_restarted = true
	else:
		get_tree().reload_current_scene()


func _on_menu_pressed() -> void:
	get_tree().paused = false
	get_tree().change_scene_to_file( "res://scenes/menu.tscn" )
