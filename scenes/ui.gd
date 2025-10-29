extends CanvasLayer


func set_health(amount : int):
	for child in $MarginContainer2/HBoxContainer.get_children():
		child.queue_free()
	for i in amount:
		var texture_rect := TextureRect.new()
		texture_rect.texture = lifeImage
		texture_rect.stretch_mode = TextureRect.STRETCH_KEEP
		$MarginContainer2/HBoxContainer.add_child(texture_rect)
		
		
static var lifeImage := load("res://graphics/lives/playerLife1_red.png")


func _on_score_timer_timeout() -> void:
	time_elapsed += 1
	Global.score = time_elapsed
	$MarginContainer/Label.text = str(time_elapsed)
	

var time_elapsed := 0
