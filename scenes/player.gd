extends CharacterBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	# position += Vector2(100, 500)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	var direction: Vector2 = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	velocity = direction * speed
	move_and_slide()
	if Input.is_action_just_pressed("shoot") and can_shoot:
		can_shoot = false
		laser.emit($LaserStartPosition.global_position)
		$LaserDebounceTimer.start()
		$LaserSound.play()


func _on_laser_debounce_timer_timeout() -> void:
	can_shoot = true
	

func play_damage_sound() -> void:
	$DamageSound.play()


signal laser(position_: Vector2)

var can_shoot := true

@export var speed := 500
