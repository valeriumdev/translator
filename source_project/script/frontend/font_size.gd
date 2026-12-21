extends SpinBox

func _ready() -> void:
	value_changed.connect(_on_value_changed)
	set_value(AppConfig.font_size)
	value_changed.emit.call_deferred(AppConfig.font_size)

func _on_value_changed(new_font_size : int) -> void:
	new_font_size = clampi(int(new_font_size),5,50)
	AppConfig.font_size = new_font_size
	ThemeDB.get_project_theme().set_default_font_size(new_font_size)
