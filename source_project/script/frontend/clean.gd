extends Button

@onready var input_text: SourceText = %source_text
var target_alpha = 0.4
@onready var current_alpha : float = get_modulate().a

func _ready() -> void:
	input_text.text_changed.connect(_on_text_changed)
	input_text.text_set.connect(_on_text_changed)

func _on_text_changed() -> void:
	target_alpha = 0.4 if input_text.get_text().is_empty() else 1.0
	set_process(true)

func _process(delta: float) -> void:
	current_alpha = move_toward(current_alpha,target_alpha,delta * 2)
	if current_alpha == target_alpha:
		set_process(false)
	var _modulate : Color = get_modulate()
	_modulate.a = current_alpha
	set_modulate(_modulate)
