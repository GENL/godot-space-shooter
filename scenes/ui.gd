extends CanvasLayer


func set_health(_amount : int):
	print('In here....')
	for child in $MarginContainer2/HBoxContainer.get_children():
		child.queue_free()
