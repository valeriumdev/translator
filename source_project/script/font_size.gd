extends SpinBox

func _ready() -> void:
	var font_size : int = Singleton.config.get_font_size()
	set_value(font_size)
	_on_value_changed(font_size)

func _on_value_changed(new_font_size : int) -> void:
	new_font_size = clampi(int(new_font_size),5,50)
	ThemeDB.get_project_theme().set_default_font_size(new_font_size)
