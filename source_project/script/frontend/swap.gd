extends Button

func _init() -> void:
	button_up.connect(_on_button_up)

func _on_button_up() -> void:
	var lang_from : LanguageSelector = %lang_from
	var lang_to : LanguageSelector = %lang_to
	var temp_selected : int = maxi(lang_from.get_selected() - 1,0)
	lang_from.select_new(lang_to.get_selected() + 1)
	lang_to.select_new(temp_selected)
	%swap_anim.play("swap_anim1")
	%translate_request.add_request()
