extends Node

const SCREENS := {
	&"title": "res://src/screens/title.tscn",
	&"menu": "res://src/screens/menu.tscn",
	&"play": "res://src/screens/play.tscn",
	&"free_mode": "res://src/screens/free_mode.tscn",
	&"orders_mode": "res://src/screens/orders_mode.tscn",
	&"gallery": "res://src/screens/gallery.tscn",
	&"options": "res://src/screens/options.tscn",
	&"about": "res://src/screens/about.tscn",
}

var _current_id: StringName
var _current: Node
var _history: Array[StringName] = []


func _ready() -> void:
	_show(&"title")


func _on_navigate(target: StringName) -> void:
	if target == &"back":
		if not _history.is_empty():
			_show(_history.pop_back())
	elif SCREENS.has(target):
		_history.append(_current_id)
		_show(target)
	else:
		push_error("Unknown screen: %s" % target)


func _show(id: StringName) -> void:
	if _current:
		_current.queue_free()
	_current_id = id
	_current = load(SCREENS[id]).instantiate()
	_current.navigate.connect(_on_navigate)
	add_child(_current)
