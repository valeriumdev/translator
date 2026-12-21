extends Node

var _error_canvas := CanvasLayer.new()
var _last_error_label: ErrorLabel = null
var _last_error_text: String = ""

func receive_error(text : String) -> void:
	push_error(text)
	if is_instance_valid(_last_error_label) and _last_error_text == text:
		_last_error_label.increment_count()
		return
	_last_error_text = text
	_last_error_label = ErrorLabel.create(text)
	_error_canvas.add_child(_last_error_label)

func _ready() -> void:
	_error_canvas.set_layer(10)
	add_sibling.call_deferred(_error_canvas)

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_IN  or what == NOTIFICATION_APPLICATION_FOCUS_OUT :
		_window_focus_changes(what == NOTIFICATION_APPLICATION_FOCUS_IN)

func _window_focus_changes(is_focused : bool) -> void :
	OS.set_low_processor_usage_mode(not is_focused)
