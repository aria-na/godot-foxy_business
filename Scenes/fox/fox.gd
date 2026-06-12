extends CharacterBody2D

const SPEED = 200.0
const JUMP_VELOCITY = -350.0
var current_score: int = 100
var is_hurt: bool = false
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")
var game_over_scene = preload("res://Scenes/game_over/game_over.tscn")

@onready var score_label = $CanvasLayer/ScoreLabel
@onready var jump_sound = $JumpSound
@onready var hurt_sound = $HurtSound

func _ready() -> void:
	score_label.text = "PLAYER SCORE: " + str(current_score)

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()
	var direction := Input.get_axis("ui_left", "ui_right")
	if direction:
		velocity.x = direction * SPEED
		if direction < 0:
			$Sprite2D.flip_h = true
		elif direction > 0:
			$Sprite2D.flip_h = false
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	move_and_slide()
	for i in get_slide_collision_count():
		var collision = get_slide_collision(i)
		var collider = collision.get_collider()
		if collider and collider.name == "Hazards_Layer":
			take_damage(5)

func take_damage(amount: int) -> void:
	if is_hurt == true:
		return
	is_hurt = true
	current_score -= amount
	current_score = max(current_score, 0)
	score_label.text = "PLAYER SCORE: " + str(current_score)
	hurt_sound.play()
	$Sprite2D.modulate = Color(1, 0, 0)
	await get_tree().create_timer(0.2).timeout
	$Sprite2D.modulate = Color(1, 1, 1)
	if current_score <= 0:
		var game_over = game_over_scene.instantiate()
		get_tree().root.add_child(game_over)
		MusicManager.play_game_over_music()
		get_tree().paused = true
		return
	await get_tree().create_timer(0.5).timeout
	is_hurt = false
