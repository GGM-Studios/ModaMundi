class_name DeskSection
extends Node2D
## One sheet of paper on the desk. Each button leads to another section or to gameplay.

signal section_requested(id: StringName)
signal gameplay_requested(mode: StringName)

@export var id: StringName
@export var title_key: String
## Sections reachable from here.
@export var links: Array[StringName] = []
## Gameplay modes (dedicated scenes) reachable from here.
@export var modes: Array[StringName] = []
## Parent section. Empty on the title screen.
@export var back_to: StringName

var _buttons: Dictionary[Button, String] = {}

@onready var _title: Label = %Title
@onready var _list: VBoxContainer = %Buttons


func _ready() -> void:
	for target in links:
		_add_button(_key(target), section_requested.emit.bind(target))
	for mode in modes:
		_add_button(_key(mode), gameplay_requested.emit.bind(mode))
	if back_to:
		_add_button("UI_COMMON_BACK", section_requested.emit.bind(back_to))
	_update_texts()
	set_active(false)


func _notification(what: int) -> void:
	if what == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_update_texts()


## Keeps keyboard focus from reaching off-screen sections.
func set_active(active: bool) -> void:
	for button in _buttons:
		button.focus_mode = Control.FOCUS_ALL if active else Control.FOCUS_NONE
	if active and not _buttons.is_empty():
		_buttons.keys()[0].grab_focus()


## Follows UI_<SCREEN>_<ELEMENT>.
func _key(element: StringName) -> String:
	return "UI_%s_%s" % [String(id).to_upper(), String(element).to_upper()]


func _add_button(key: String, on_pressed: Callable) -> void:
	var button := Button.new()
	button.custom_minimum_size = Vector2(320, 56)
	button.pressed.connect(on_pressed)
	_list.add_child(button)
	_buttons[button] = key


func _update_texts() -> void:
	_title.text = tr(title_key)
	for button in _buttons:
		button.text = tr(_buttons[button])
