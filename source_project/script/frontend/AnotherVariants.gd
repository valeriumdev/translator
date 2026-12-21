class_name AnotherVariants extends RichTextLabel

var _current_variants: Dictionary[String, PackedStringArray] = {}
var _hovered_word: String = ""

const kColorHeader := "#636b78"
const kColorNormal := "#a6adb8"
const kColorHover := "#ffffff"

func _ready() -> void:
	override_font(%font_size.get_value())
	_connections()

func _connections() -> void:
	meta_clicked.connect(_on_meta_clicked)
	meta_hover_started.connect(_on_meta_hover_started)
	meta_hover_ended.connect(_on_meta_hover_ended)
	%clean.button_up.connect(clear)
	%translate_request.variants_extracted.connect(_update_variants)
	%translate_variants.toggled.connect(set_visible)
	%font_size.value_changed.connect(override_font)

func override_font(new_value : float) -> void:
	var new_font_size:= clampf(new_value,5,50)
	add_theme_font_size_override("font_size", int(new_font_size * 0.8))

func _on_meta_clicked(meta: Variant) -> void:
	DisplayServer.clipboard_set(str(meta))

func _update_variants(new_variants: Dictionary[String, PackedStringArray]) -> void:
	_current_variants = new_variants
	_hovered_word = ""
	_render_variants()

func _on_meta_hover_started(meta: Variant) -> void:
	_hovered_word = str(meta)
	_render_variants()

func _on_meta_hover_ended(_meta: Variant) -> void:
	_hovered_word = ""
	_render_variants()

func _render_variants() -> void:
	clear()
	if _current_variants.is_empty():
		return
	var base_size := get_theme_font_size("normal_font_size")
	var sub_size := int(base_size * 0.9)
	var pos_keys := _current_variants.keys()
	for i in pos_keys.size():
		var pos_name: String = pos_keys[i]
		push_color(Color(kColorHeader))
		push_font_size(sub_size)
		add_text(pos_name)
		pop()
		pop()
		newline()
		var words := _current_variants[pos_name]
		for j in words.size():
			var word := words[j]
			var word_color := kColorHover if word == _hovered_word else kColorNormal
			add_text("  ")
			push_meta(word)
			push_color(Color(word_color))
			add_text(word)
			pop()
			pop()
			if j < words.size() - 1:
				newline()
		if i < pos_keys.size() - 1:
			newline()
