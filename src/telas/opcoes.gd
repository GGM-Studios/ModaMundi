extends "res://src/telas/tela.gd"


func _ready() -> void:
	super()
	%BotaoPortugues.pressed.connect(TranslationServer.set_locale.bind("pt_BR"))
	%BotaoIngles.pressed.connect(TranslationServer.set_locale.bind("en"))
