class_name TranslateRequest extends HTTPRequest

signal variants_extracted(new_variants: Dictionary[String, PackedStringArray])
signal translate_extracted(new_text: String)

@onready var spam_timer: Timer = %spam_request_protector

var text:= ""
var lang_from:= ""
var lang_to:= ""
var last_completed_url:= ""
var last_getting_url:= ""
var active_request_url:= ""

func _ready() -> void:
	spam_timer.timeout.connect(on_timer_end)
	request_completed.connect(_on_request_completed)

func on_timer_end() -> void:
	_add_request_check()

func _add_request_check() -> void:
	if last_completed_url != last_getting_url:
		add_request()

func add_request() -> void:
	var uri_text : String = text.uri_encode()
	if uri_text.is_empty():
		return
	last_getting_url = "https://translate.googleapis.com/translate_a/single?client=gtx" \
		+ "&sl=" + lang_from \
		+ "&tl=" + lang_to \
		+ "&dt=t&dt=bd&dt=ex&dt=rm" \
		+ "&q=" + uri_text
	if get_http_client_status() != HTTPClient.STATUS_DISCONNECTED or not spam_timer.is_stopped():
		return
	if Expected.check(request(last_getting_url),Error.OK,"Ошибка при создании HTTP-запроса.").is_ok:
		active_request_url = last_getting_url 
		spam_timer.start() 

func _on_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray) -> void:
	last_completed_url = active_request_url
	_add_request_check()
	
	var parsed := Expected.check(result, HTTPRequest.RESULT_SUCCESS, "Не удалось связаться с сервером перевода.")\
		.then_check(response_code, 200, "Ошибка сервера: " + str(response_code), body)\
		.and_then(_parse_json)
	parsed.map(_extract_translated_text).map(translate_extracted.emit)
	parsed.map(_extract_another_variants).map(variants_extracted.emit)


func _parse_json(body: PackedByteArray) -> Expected:
	var json := JSON.new()
	var err := json.parse(body.get_string_from_utf8())
	return Expected.check(err, Error.OK, "Ошибка парсинга JSON.", json.get_data())

func _extract_translated_text(response_data: Variant) -> String:
	var translated_text: String = ""
	if not text.is_empty() and response_data is Array and not response_data.is_empty() and response_data[0] is Array:
		for data in response_data[0]:
			if data is Array and not data.is_empty() and data[0] is String:
				translated_text += data[0]
	return translated_text

const POS_MAP := {
	"noun": "существительное",
	"verb": "глагол",
	"adjective": "прилагательное",
	"adverb": "наречие",
	"pronoun": "местоимение",
	"preposition": "предлог",
	"conjunction": "союз",
	"interjection": "междометие",
	"particle": "частица",
	"article": "артикль",
	"abbreviation": "аббревиатура",
	"auxiliary verb": "вспомогательный глагол",
	
	"phrase": "фраза",
	"idiom": "идиома",
	"numeral": "числительное",
	"determiner": "определитель",
	"suffix": "суффикс",
	"prefix": "приставка",
	"symbol": "символ"
}

func _extract_another_variants(response_data: Variant) -> Dictionary[String, PackedStringArray]:
	var variants: Dictionary[String, PackedStringArray] = {}
	if response_data is Array and response_data.size() > 1 and response_data[1] is Array:
		for category in response_data[1]:
			if category is Array and category.size() > 1 and category[0] is String and category[1] is Array:
				var raw_pos: String = category[0].to_lower().strip_edges()
				var translated_pos: String = POS_MAP.get(raw_pos, category[0])
				var words: PackedStringArray = []
				
				for word in category[1]:
					if word is String and word.strip_edges().to_lower() != "":
						words.push_back(word)
						
				if not words.is_empty():
					variants[translated_pos] = words
					
	return variants
