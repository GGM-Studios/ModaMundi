extends DeskSection
## Options sheet: language selector.

const LANGUAGES := {
	"pt_BR": "UI_OPTIONS_LANG_PT",
	"en": "UI_OPTIONS_LANG_EN",
}


func _ready() -> void:
	super()
	var group := ButtonGroup.new()
	var index := 0
	for locale: String in LANGUAGES:
		_add_button(LANGUAGES[locale], TranslationServer.set_locale.bind(locale))
		var button: Button = _list.get_child(-1)
		button.toggle_mode = true
		button.button_group = group
		button.button_pressed = TranslationServer.get_locale().begins_with(locale.left(2))
		_list.move_child(button, index)
		index += 1
	_update_texts()
	set_active(false)
