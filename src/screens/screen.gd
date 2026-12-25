extends Control

signal navigate(target: StringName)


func _ready() -> void:
	# Every button with a "target" metadata navigates to that screen.
	for button: Button in find_children("*", "Button"):
		if button.has_meta(&"target"):
			button.pressed.connect(navigate.emit.bind(button.get_meta(&"target")))
