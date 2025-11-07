extends Area2D


func _ready() -> void:
	var random_number_generator := RandomNumberGenerator.new()
	var path: String = (
		"res://graphics/meteors/" + str(random_number_generator.randi_range(1, 6)) + ".png"
	)
	$Sprite2D.texture = load(path)
	# Set the start position
	var width := int(get_viewport().get_visible_rect().size.x)
	var ramdom_x := random_number_generator.randi_range(0, width)
	var ramdom_y := random_number_generator.randi_range(-150, -50)
	position = Vector2(ramdom_x, ramdom_y)
	speed = random_number_generator.randi_range(200, 500)
	rotation_speed = random_number_generator.randi_range(-100, 100)
	direction_x = random_number_generator.randf_range(-1, 1)


func _process(delta: float) -> void:
	position += Vector2(direction_x, 1.0) * speed * delta
	rotation_degrees += rotation_speed * delta


func _on_body_entered(_body: Node2D) -> void:
	collision.emit()


func _on_area_entered(area: Area2D) -> void:
	area.queue_free()
	$ExplosionSound.play()
	$Sprite2D.hide()
	# We delete he the Collinsion Shape so that the meteor (Sprite2D) can't collide with
	# anything anymore while being invisible.
	$CollisionShape2D.queue_free()
	await get_tree().create_timer($ExplosionSound.stream.get_length()).timeout
	queue_free()


var speed: int
var rotation_speed: int
var direction_x: float


signal collision
