extends Node2D


func _ready() -> void:
	animate_stars()


func _on_meteor_timer_timeout() -> void:
	# 2. create an instance of the scene
	var meteor := meteor_scene.instantiate()
	# 3. attach the node ot the scene tree
	$Meteors.add_child(meteor)


func _on_player_laser(position_: Vector2) -> void:
	var laser := laser_scene.instantiate()
	laser.position = position_
	$Lasers.add_child(laser)
	

func animate_stars() -> void:
	var size := get_viewport().get_visible_rect().size
	var rgn = RandomNumberGenerator.new()
	for star in $Stars.get_children():
		var random_x := rgn.randf_range(0, size.x)
		var random_y := rgn.randf_range(0, size.y)
		star.position = Vector2(random_x, random_y)
		var random_scale := rgn.randf_range(1, 2)
		star.scale = Vector2(random_scale, random_scale)	
		star.speed_scale = rgn.randf_range(0.6, 1.4)
		star.play()
		

var meteor_scene: PackedScene = load("res://scenes/meteor.tscn")
var laser_scene: PackedScene = load("res://scenes/laser.tscn")
