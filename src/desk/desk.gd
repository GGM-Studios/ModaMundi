extends Node2D
## Menu desk: a single scene where the camera slides between sections.

signal gameplay_requested(mode: StringName)

const START_SECTION := &"title"

@export var slide_seconds := 0.6

var _sections: Dictionary[StringName, DeskSection] = {}
var _current: DeskSection
var _tween: Tween

@onready var _camera: Camera2D = $Camera


func _ready() -> void:
	for section: DeskSection in $Sections.get_children():
		_sections[section.id] = section
		section.section_requested.connect(go_to)
		section.gameplay_requested.connect(gameplay_requested.emit)
	go_to(START_SECTION, false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and _current.back_to:
		go_to(_current.back_to)


## Slides the camera to a section. Also usable when returning from gameplay.
func go_to(id: StringName, animate := true) -> void:
	if not _sections.has(id):
		push_error("Unknown desk section: %s" % id)
		return
	if _current:
		_current.set_active(false)
	_current = _sections[id]
	_current.set_active(true)
	if _tween:
		_tween.kill()
	if not animate:
		_camera.position = _current.position
		return
	_tween = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_tween.tween_property(_camera, "position", _current.position, slide_seconds)
