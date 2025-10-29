extends Area2D


func _ready() -> void:
	var tween = create_tween()
	tween.tween_property(
		$Sprite2D,
		'scale',
		Vector2.ONE,
		0.2,
	).from(Vector2.ZERO)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.y -= speed * delta
	

@export var speed := 500
