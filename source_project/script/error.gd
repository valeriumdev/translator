class_name ErrorLabel extends ColorRect

static func create(error_text : String) -> ErrorLabel:
	var error_label : ErrorLabel = load("uid://biagmib2dnlhm").instantiate()
	error_label.get_node("text").set_text(error_text)
	return error_label

func _on_button_button_up() -> void:
	queue_free()
