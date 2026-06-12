extends CharacterBody2D

var bullet_scene = preload("res://Scenes/boss_bullet/boss_bullet.tscn")
var explosion_scene = preload("res://Scenes/explosion/explosion.tscn")
var game_over_scene = preload("res://Scenes/game_over/game_over.tscn")
var health: int = 100
var has_started: bool = false
var is_awake: bool = false
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var shoot_point = $ShootPoint
@onready var countdown_timer = $BossCountdown
@onready var shoot_timer = $ShootTimer
@onready var anim_player = $AnimationPlayer
@onready var health_label = $CanvasLayer/VBoxContainer/BossHealthLabel
@onready var time_label = $CanvasLayer/VBoxContainer/TimerLabel
@onready var hit_sound = $HitSound
@onready var shoot_sound = $ShootSound
@onready var death_sound = $DeathSound

func _ready() -> void:
	health_label.hide()
	time_label.hide()

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	move_and_slide()
	if has_started == true and health > 0:
		time_label.text = "Time: " + str(int(countdown_timer.time_left))

func _on_activation_zone_body_entered(body: Node2D) -> void:
	if body.name == "Fox" and is_awake == false:
		is_awake = true
		health_label.show()
		time_label.show()
		health_label.text = "Boss: " + str(health)
		shoot_timer.start()

func _on_shoot_timer_timeout() -> void:
	var bullet = bullet_scene.instantiate()
	bullet.global_position = shoot_point.global_position
	get_parent().add_child(bullet)
	shoot_sound.play()
	if has_started == false:
		has_started = true
		countdown_timer.start()

func _on_shell_weak_point_body_entered(body: Node2D) -> void:
	if body.name == "Fox":
		body.velocity.y = body.JUMP_VELOCITY * 1.2
		health -= 20
		health_label.text = "Boss: " + str(health)
		hit_sound.play()
		$Sprite2D.modulate = Color(1, 0, 0)
		await get_tree().create_timer(0.2).timeout
		$Sprite2D.modulate = Color(1, 1, 1)
		if health <= 0:
			death_sound.play()
			await get_tree().create_timer(0.3).timeout
			countdown_timer.stop()
			var boom = explosion_scene.instantiate()
			boom.global_position = global_position
			boom.scale = Vector2(3, 3)
			get_parent().add_child(boom)
			get_tree().call_group("victory_path", "reveal_platforms")
			queue_free()

func _on_boss_countdown_timeout() -> void:
	if health > 0:
		var game_over = game_over_scene.instantiate()
		get_tree().root.add_child(game_over)
		MusicManager.play_game_over_music()
		get_tree().paused = true
	else:
		countdown_timer.stop()
		var boom = explosion_scene.instantiate()
		boom.global_position = global_position
		boom.scale = Vector2(3, 3)
		get_parent().add_child(boom)
		get_tree().call_group("victory_path", "reveal_platforms")
		queue_free()
