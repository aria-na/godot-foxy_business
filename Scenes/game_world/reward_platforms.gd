extends TileMapLayer

func _ready() -> void:
	hide()
	position.y -= 5000

func reveal_platforms() -> void:
	position.y += 5000
	show()
