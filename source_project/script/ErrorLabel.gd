class_name ErrorLabel extends ColorRect

var _base_text: String = ""
var _count: int = 1

static func create(error_text : String) -> ErrorLabel:
	var error_label : ErrorLabel = load("uid://biagmib2dnlhm").instantiate()
	error_label.setup(error_text)
	return error_label

func _ready() -> void:
	%accept.button_up.connect(_on_accept_button_up)

func setup(error_text: String) -> void:
	_base_text = error_text
	_update_label()

func _update_label() -> void:
	var display_text := _base_text
	if _count > 1:
		display_text += " (%d)" % _count
	%text.set_text(display_text)

func _on_accept_button_up() -> void:
	queue_free()

func increment_count() -> void:
	_count += 1
	_update_label()
