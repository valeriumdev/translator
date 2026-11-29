extends Button

@onready var anim : AnimationPlayer = %copy_animation

func _on_button_up() -> void:
	if anim.is_playing():
		anim.stop()
	anim.play("copy_pressed")
