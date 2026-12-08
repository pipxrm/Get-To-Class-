extends Sprite2D

const SPEED = 300

func _ready() -> void:
	position = Vector2(799, 300)	
	
func _process(delta: float) -> void:
	position.x -= SPEED * delta

	if position.x < -1500:
		queue_free()
