class_name SourceText extends TextEdit

@onready var translate_request: TranslateRequest = %translate_request

func _ready() -> void:
	%clean.button_up.connect(_on_clean_button_up)
	%paste.button_up.connect(_on_paste_button_up)
	text_changed.connect(_text_changed)

func _text_changed() -> void:
	translate_request.text = get_text()
	translate_request.add_request()

func _on_clean_button_up() -> void:
	clear()
	grab_focus()
	_text_changed()

func _on_paste_button_up() -> void:
	text += DisplayServer.clipboard_get()
	_text_changed()
