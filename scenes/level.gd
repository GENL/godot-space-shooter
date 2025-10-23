extends Node2D


# 1. load the scene


func _on_meteor_timer_timeout() -> void:
	# 2. create an instance of the scene
	var meteor := meteor_scene.instantiate()
	# 3. attach the node ot the scene tree
	$Meteors.add_child(meteor)


func _on_player_laser(position_: Vector2) -> void:
	var laser := laser_scene.instantiate()
	laser.position = position_
	$Lasers.add_child(laser)
	

var meteor_scene: PackedScene = load("res://scenes/meteor.tscn")
var laser_scene: PackedScene = load("res://scenes/laser.tscn")
