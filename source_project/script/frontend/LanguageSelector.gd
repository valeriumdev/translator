@tool class_name LanguageSelector extends OptionButton

@export_tool_button("_create_language_items") var create : Callable = _create_language_items

@onready var translate_request: TranslateRequest = %translate_request

func get_language_api() -> String:
	var lang : String = get_item_text(get_selected())
	if !kLanguages.has(lang):
		Singleton.receive_error("unknown language: %s" % [lang])
	return kLanguages.get(lang,"")

func _ready() -> void:
	if Engine.is_editor_hint() : 
		return
	_select_int(AppConfig.get(get_name()))
	item_selected.connect(_item_selected)
	_set_lang_api()

func select_new(new_item_index_selected : int) -> void:
	_select_int(new_item_index_selected)
	_item_selected(new_item_index_selected)

func _item_selected(new_item_index_selected : int) -> void:
	AppConfig.set(get_name(),new_item_index_selected)
	_set_lang_api()
	translate_request.add_request()

func _set_lang_api() -> void:
	translate_request.set(get_name(),get_language_api())

const kLanguages: Dictionary[String,String] = {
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

func _create_language_items() -> void:
	clear()
	for laguage in kLanguages:
		add_item(laguage)
	notify_property_list_changed()
