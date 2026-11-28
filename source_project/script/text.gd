class_name TranslateText extends TextEdit

const kPlaceHolderText := ""

func _on_clean_button_up() -> void:
	set_text(kPlaceHolderText)
	%translated_text.set_text(kPlaceHolderText)
	grab_focus()

func _on_paste_button_up() -> void:
	set_text(DisplayServer.clipboard_get())

func _on_copy_button_up() -> void:
	DisplayServer.clipboard_set(%translated_text.get_text())
