class_name Expected extends RefCounted

var is_ok: bool
var value: Variant

func _init(_is_ok: bool, _value: Variant = null) -> void:
	is_ok = _is_ok
	value = _value

static func ok(val: Variant = null) -> Expected:
	return Expected.new(true, val)

static func err(error_text: String) -> Expected:
	Singleton.receive_error(error_text)
	return Expected.new(false)

static func check(actual: Variant, expected: Variant, error_text: String, pass_value: Variant = null) -> Expected:
	return Expected.ok(pass_value) if actual == expected else Expected.err(error_text)

func then_check(actual: Variant, expected: Variant, error_text: String, pass_value: Variant = null) -> Expected:
	return Expected.check(actual, expected, error_text, pass_value) if is_ok else self

func and_then(callable: Callable) -> Expected:
	return callable.call(value) if is_ok else self

func map(callable: Callable) -> Expected:
	return Expected.ok(callable.call(value)) if is_ok else self
