extends CheckBox

func _ready() -> void:
	toggled.connect(_on_toggled)
	set_pressed(AppConfig.translate_variants)
	toggled.emit(AppConfig.translate_variants)

func _on_toggled(toggled_on: bool) -> void:
	AppConfig.translate_variants = toggled_on
	%another_variants.set_visible(toggled_on)
