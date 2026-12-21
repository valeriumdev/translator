extends Button

@onready var anim : AnimationPlayer = %copy_animation

func _ready() -> void:
	button_up.connect(_on_button_up)
	%another_variants.meta_clicked.connect(_on_button_up.unbind(1))
	%translated_text.meta_clicked.connect(_on_button_up.unbind(1))

func _on_button_up() -> void:
	if anim.is_playing():
		anim.stop()
	anim.play("copy_pressed")
