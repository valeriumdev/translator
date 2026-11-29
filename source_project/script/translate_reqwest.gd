class_name TranslateRequest extends HTTPRequest

var busy : bool = false
var last_url : String = ""

func _ready() -> void:
	%swap.button_up.connect(add_request)
	%paste.button_up.connect(add_request)
	

func add_request() -> void:
	var text : String = %text.get_text().uri_encode()
	if text.is_empty():
		return
	var request_url : String = "https://translate.googleapis.com/translate_a/single?client=gtx&sl=" + %lang_from.get_language_api() + "&tl=" + %lang_to.get_language_api() + "&dt=t&q=" + text
	last_url = request_url
	if busy : 
		return
	request_completed.connect(_on_request_completed.bind(request_url),CONNECT_ONE_SHOT)
	busy = Expected.check(request(request_url),Error.OK,"Ошибка при создании HTTP-запроса.").is_ok

func _on_request_completed(result: int, response_code: int, _headers: PackedStringArray, body: PackedByteArray, url : String) -> void:
	busy = false
	if url != last_url:
		add_request()
	Expected.check(result, HTTPRequest.RESULT_SUCCESS, "Не удалось связаться с сервером перевода.")\
		._and_then(Expected.check.bind(response_code,200,"Ошибка сервера: " + str(response_code)))\
		._transform(_parse_json.bind(body))

func _parse_json(body : PackedByteArray) -> void:
	var json_string: String = body.get_string_from_utf8()
	var json : JSON = JSON.new()
	var parse_err : Error = json.parse(json_string)
	if !Expected.check(parse_err, Error.OK, "Ошибка парсинга JSON."):
		return
	var response_data : Variant = json.get_data()
	var translated_text: String = ""
	if !%text.get_text().is_empty() && response_data is Array && !response_data.is_empty() && response_data[0] is Array:
		for sentence in response_data[0]:
			if sentence is Array && !sentence.is_empty() && sentence[0] is String:
				translated_text += sentence[0]
	%translated_text.set_text(translated_text)
