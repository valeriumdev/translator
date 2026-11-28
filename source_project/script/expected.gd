class_name Expected extends RefCounted

var is_ok : bool = true

func _init(_is_ok : bool) -> void:
	is_ok = _is_ok

static func check(value : Variant,expected : Variant, error_text : String) -> Expected:
	var _is_ok : bool = value == expected
	if !_is_ok:
		Singleton.receive_error(error_text)
	return Expected.new(_is_ok)

static func ok() -> Expected:
	return Expected.new(true)

static func got_error() -> Expected:
	return Expected.new(false)

func _and_then(callable : Callable) -> Expected:
	if is_ok:
		return callable.call()
	return self

func _transform(callable : Callable) -> Expected:
	if is_ok:
		callable.call()
	return self
