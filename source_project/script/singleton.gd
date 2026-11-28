extends Node

var error_canvas : CanvasLayer = (
	func() -> CanvasLayer :
		var layer : CanvasLayer = CanvasLayer.new()
		layer.set_layer(10)
		return layer
		).call()
var config : Config = Config.new()

func receive_error(text : String) -> void:
	push_error(text)
	error_canvas.add_child(ErrorLabel.create(text))

func _ready() -> void:
	add_sibling.call_deferred(error_canvas)
	config.load_settings()
	if !config.settings_exist():
		return
	DisplayServer.window_set_position(config.get_window_position())
	DisplayServer.window_set_size(config.get_window_size())

func _exit_tree() -> void:
	config.save_config()

func _notification(what: int) -> void:
	if what == NOTIFICATION_APPLICATION_FOCUS_IN  || what == NOTIFICATION_APPLICATION_FOCUS_OUT :
		_window_focus_changes(what == NOTIFICATION_APPLICATION_FOCUS_IN)

func _window_focus_changes(is_focused : bool) -> void :
	get_tree().set_pause(!is_focused)
