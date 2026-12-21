extends RichTextLabel

func _ready() -> void:
	%clean.button_up.connect(clear)
	%copy.button_up.connect(_copy_current_text)
	meta_clicked.connect(_on_meta_clicked)
	%translate_request.translate_extracted.connect(set_new_text)

func _copy_current_text() -> void:
	DisplayServer.clipboard_set(get_parsed_text())

func _on_meta_clicked(meta: Variant) -> void:
	DisplayServer.clipboard_set(str(meta))

func set_new_text(new_text : String) -> void:
	clear()
	push_meta(new_text)
	add_text(new_text)
