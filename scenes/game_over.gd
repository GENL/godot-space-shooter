extends Control


func _ready() -> void:
	$CenterContainer/VBoxContainer/ScoreLabel.text += str(Global.score)


func _input(event: InputEvent) -> void:
	if event.is_action_pressed("start-new-game"):
		get_tree().change_scene_to_packed(level_scene)


var level_scene: PackedScene = load("res://scenes/level.tscn")
