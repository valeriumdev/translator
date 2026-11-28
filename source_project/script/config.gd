class_name Config extends ConfigFile

const kSectionSettings := "settings"
const kKeyWindowRect := "window_rect2i"
const kKeyFontSize := "font_size"
const kKeyAlwaysOnTop := "always_on_top"
const kKeyLangFrom := "lang_from"
const kKeyLangTo := "lang_to"

const kDefaultWindowRect := Rect2i(Vector2i(0,0),Vector2i(720,480))

func settings_exist() -> bool:
	return FileAccess.file_exists(get_config_path())

func load_settings() -> void:
	if !settings_exist(): 
		return
	Expected.check(self.load(get_config_path()),Error.OK,
		"Config file exists, but could not be loaded.")

func set_window_size(new_size : Vector2i) -> void:
	_set_window_rect(null,new_size)

func set_window_position(new_position : Vector2i) -> void:
	_set_window_rect(new_position,null)

func _set_window_rect(new_position : Variant , new_size : Variant) -> void:
	var window_rect: Rect2i = get_value(kSectionSettings, kKeyWindowRect, kDefaultWindowRect)
	if new_position != null : window_rect.position = new_position
	if new_size != null : window_rect.size = new_size
	set_value(kSectionSettings, kKeyWindowRect, window_rect)

func set_font_size(new_size : int) -> void:
	set_value(kSectionSettings,kKeyFontSize,new_size)

func set_always_on_top(new_value : bool) -> void:
	set_value(kSectionSettings,kKeyAlwaysOnTop,new_value)

func set_lang_from(index : int) -> void:
	set_value(kSectionSettings,kKeyLangFrom,index)

func set_lang_to(index : int) -> void:
	set_value(kSectionSettings,kKeyLangTo,index)

func get_window_size() -> Vector2i:
	return get_value(kSectionSettings,kKeyWindowRect,kDefaultWindowRect).size

func get_window_position() -> Vector2i:
	return get_value(kSectionSettings,kKeyWindowRect,kDefaultWindowRect).position

func get_font_size() -> int:
	return get_value(kSectionSettings,kKeyFontSize,20)

func is_always_on_top() -> bool:
	return get_value(kSectionSettings,kKeyAlwaysOnTop,true)

func get_config_path() -> String:
	return OS.get_executable_path().get_base_dir().path_join("settings.cfg")

func get_lang_from() -> int:
	return get_value(kSectionSettings,kKeyLangFrom,0)

func get_lang_to() -> int:
	return get_value(kSectionSettings,kKeyLangTo,0)

func save_config() -> void:
	set_window_position(DisplayServer.window_get_position(0))
	set_window_size(DisplayServer.window_get_size(0))
	set_font_size(ThemeDB.get_project_theme().get_default_font_size())
	set_always_on_top(DisplayServer.window_get_flag(DisplayServer.WINDOW_FLAG_ALWAYS_ON_TOP))
	Expected.check(save(get_config_path()),Error.OK,
		"Could not save config file.")
