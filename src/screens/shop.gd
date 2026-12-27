extends Control
## Placeholder for the shop.

signal navigate(target: StringName)


func _ready() -> void:
	%Title.text = tr("DESK_SHOP")
	%Back.text = tr("DESK_BACK")
	%Back.pressed.connect(navigate.emit.bind(&"back"))
	%Back.grab_focus()
