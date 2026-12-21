extends Node

const kSection := "settings"
var _cfg := ConfigFile.new()

var window_rect := Rect2i(DisplayServer.window_get_position(), DisplayServer.window_get_size())
var font_size := 20
var always_on_top := true
var lang_from := 0
var lang_to := 0
var translate_variants := true

func _init() -> void:
	load_settings()
	set_settings()

func _exit_tree() -> void:
	collect_settings()
	save_settings()

func set_settings() -> void:
	DisplayServer.window_set_position(window_rect.position)
	DisplayServer.window_set_size(window_rect.size)

func collect_settings() -> void:
	window_rect = Rect2i(DisplayServer.window_get_position(),DisplayServer.window_get_size())

func get_config_path() -> String:
	return OS.get_executable_path().get_base_dir().path_join("settings.cfg")

func load_settings() -> void:
	if not FileAccess.file_exists(get_config_path()):
		save_settings()
		return
	Expected.check(_cfg.load(get_config_path()), Error.OK, "Could not load config.")
	for key in _get_setting_keys():
		set(key, _cfg.get_value(kSection, key, get(key)))

func save_settings() -> void:
	for key in _get_setting_keys():
		_cfg.set_value(kSection, key, get(key))
	Expected.check(_cfg.save(get_config_path()), Error.OK, "Could not save config.")

func _get_setting_keys() -> Array[String]:
	var keys: Array[String] = []
	for prop in get_property_list():
		if prop.usage & PROPERTY_USAGE_SCRIPT_VARIABLE && !prop.name.begins_with("_"):
			keys.push_back(prop.name)
	return keys
