extends CheckBox

func _ready() -> void:
	button_up.connect(_on_button_up)
	set_pressed(AppConfig.always_on_top)
	_on_button_up()

func _on_button_up() -> void:
	var on_top := is_pressed()
	AppConfig.always_on_top = on_top
	DisplayServer.window_set_flag(DisplayServer.WINDOW_FLAG_ALWAYS_ON_TOP, on_top )
