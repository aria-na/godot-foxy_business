extends Area2D

var speed: float = 250.0

func _physics_process(delta: float) -> void:
	position.x -= speed * delta

func _on_body_entered(body: Node2D) -> void:
	if body.name == "Fox" and body.has_method("take_damage"):
		body.take_damage(15)
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
