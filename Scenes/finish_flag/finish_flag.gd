extends Area2D

var victory_scene = preload("res://Scenes/victory_screen/victory_screen.tscn")

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Fox":
		var final_score = body.current_score
		var victory = victory_scene.instantiate()
		get_tree().root.add_child(victory)
		victory.setup(final_score)
		MusicManager.play_win_music()
		get_tree().paused = true
