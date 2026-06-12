extends CharacterBody2D

const SPEED = 50.0
var direction = -1
var gravity = ProjectSettings.get_setting("physics/2d/default_gravity")

@onready var ledge_check = $LedgeCheck
@onready var sprite = $Sprite2D

func _physics_process(delta: float) -> void:
	if not is_on_floor():
		velocity.y += gravity * delta
	if is_on_wall() or not ledge_check.is_colliding():
		direction *= -1
		sprite.flip_h = (direction > 0)
		ledge_check.position.x *= -1
	velocity.x = direction * SPEED
	move_and_slide()

func _on_hitbox_body_entered(body: Node2D) -> void:
	if body.name == "Fox" and body.has_method("take_damage"):
		body.take_damage(10)
