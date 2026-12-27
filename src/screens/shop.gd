extends Control
## Placeholder for the shop.

signal navigate(target: StringName)


func _ready() -> void:
	%Title.text = tr("UI_SHOP_TITLE")
	%Back.text = tr("UI_COMMON_BACK")
	%Back.pressed.connect(navigate.emit.bind(&"back"))
	%Back.grab_focus()
