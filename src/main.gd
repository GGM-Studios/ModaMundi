extends Node

const DESK := preload("res://src/desk/desk.tscn")
const GAMEPLAY := {
	&"free_mode": "res://src/screens/free_mode.tscn",
	&"requests_mode": "res://src/screens/requests_mode.tscn",
	&"shop": "res://src/screens/shop.tscn",
}
## Names emitted by the desk mapped to gameplay screen ids.
const DESK_MODES := {
	&"free": &"free_mode",
	&"requests": &"requests_mode",
	&"shop": &"shop",
}
const DESK_SECTIONS: Array[StringName] = [&"title", &"menu", &"play", &"gallery", &"options", &"about"]

var _current_id: StringName
var _current: Node
var _history: Array[StringName] = []


func _ready() -> void:
	TranslationServer.set_locale("pt_BR")
	_show_desk(&"title")


func _on_navigate(target: StringName) -> void:
	if target == &"back":
		if _history.is_empty():
			_show_desk(&"play")
		else:
			_show_gameplay(_history.pop_back())
	elif GAMEPLAY.has(target):
		if _current_id:
			_history.append(_current_id)
		_show_gameplay(target)
	elif DESK_SECTIONS.has(target):
		_show_desk(target)
	else:
		push_error("Unknown screen: %s" % target)


func _on_gameplay_requested(mode: StringName) -> void:
	_on_navigate(DESK_MODES.get(mode, mode))


func _show_desk(section: StringName) -> void:
	_history.clear()
	var desk := DESK.instantiate()
	desk.gameplay_requested.connect(_on_gameplay_requested)
	_swap(desk, &"")
	desk.go_to(section, false)


func _show_gameplay(id: StringName) -> void:
	var screen: Node = load(GAMEPLAY[id]).instantiate()
	screen.navigate.connect(_on_navigate)
	_swap(screen, id)


func _swap(next: Node, id: StringName) -> void:
	if _current:
		remove_child(_current)
		_current.queue_free()
	_current_id = id
	_current = next
	add_child(_current)
