extends "res://src/screens/screen.gd"


func _ready() -> void:
	super()
	%PortugueseButton.pressed.connect(TranslationServer.set_locale.bind("pt_BR"))
	%EnglishButton.pressed.connect(TranslationServer.set_locale.bind("en"))
