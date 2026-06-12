extends Node

var game_music = preload("res://Assets/sound/game.mp3")
var game_over_music = preload("res://Assets/sound/game_over.mp3")
var win_music = preload("res://Assets/sound/game_win.mp3")

var music_player: AudioStreamPlayer

func _ready() -> void:
	music_player = $MusicPlayer
	play_game_music()

func play_game_music() -> void:
	if music_player == null:
		return
	music_player.stream = game_music
	music_player.play()

func play_game_over_music() -> void:
	if music_player == null:
		return
	music_player.stream = game_over_music
	music_player.play()

func play_win_music() -> void:
	if music_player == null:
		return
	music_player.stream = win_music
	music_player.play()
