extends Control

func _on_restart_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
	MusicManager.play_game_music()
	get_tree().change_scene_to_file("res://Scenes/game_world/game_world.tscn")

func _on_quit_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
	MusicManager.play_game_music()
	get_tree().change_scene_to_file("res://Scenes/title_scene/title_scene.tscn")
