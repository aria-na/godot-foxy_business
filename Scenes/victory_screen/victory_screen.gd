extends Control

var star_texture = preload("res://Assets/star.png")

@onready var score_label = $CanvasLayer/BGPanel/VBoxContainer/ScoreLabel
@onready var stars_container = $CanvasLayer/BGPanel/VBoxContainer/StarsContainer

func setup(final_score: int) -> void:
	score_label.text = "Score: " + str(final_score)
	var star_count = 0
	if final_score >= 75:
		star_count = 3
	elif final_score >= 40:
		star_count = 2
	elif final_score >= 5:
		star_count = 1
	for i in star_count:
		var star = TextureRect.new()
		star.texture = star_texture
		star.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		star.custom_minimum_size = Vector2(48, 48)
		star.size = Vector2(48, 48)
		star.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		stars_container.add_child(star)

func _on_play_again_button_pressed() -> void:
	get_tree().paused = false
	queue_free()
	MusicManager.play_game_music()
	get_tree().change_scene_to_file("res://Scenes/game_world/game_world.tscn")
