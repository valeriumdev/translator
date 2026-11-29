@tool class_name LanguageSelector extends OptionButton

@export_tool_button("_create_language_items") var create : Callable = _create_language_items

const kLanguages: Dictionary = {
	"Определить язык": "auto",
	"Русский": "ru",
	"Английский": "en",
	"Немецкий": "de",
	"Французский": "fr",
	"Испанский": "es",
	"Итальянский": "it",
	"Японский": "ja",
	"Корейский": "ko",
	"Китайский (упрощённый)": "zh-CN",
	"Китайский (традиционный)": "zh-TW"
}

func get_language_api() -> String:
	var lang : String = get_item_text(get_selected())
	if !kLanguages.has(lang):
		Singleton.receive_error("unknown language: %s" % [lang])
	return kLanguages.get(lang,"")

func _ready() -> void:
	if Engine.is_editor_hint() : 
		return
	_select_int(Singleton.config.call("get_" + get_name()))
	item_selected.connect(
		func (new_item_index_selected : int) -> void:
			Singleton.config.call("set_" + get_name(), new_item_index_selected)
			%translate_reqwest.add_request()
	)

func _create_language_items() -> void:
	clear()
	for laguage in kLanguages:
		add_item(laguage)
	notify_property_list_changed()

func _on_swap_button_up() -> void:
	var temp_selected : int = maxi(get_selected() - 1,0)
	var ls : LanguageSelector = %lang_to
	_select_int(ls.get_selected() + 1)
	ls._select_int(temp_selected)
	Singleton.config.set_lang_from(get_selected())
	Singleton.config.set_lang_to(ls.get_selected())
