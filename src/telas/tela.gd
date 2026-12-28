extends Control

signal navegar(alvo: StringName)


func _ready() -> void:
	# Todo botão com o metadado "alvo" navega para essa tela.
	for botao: Button in find_children("*", "Button"):
		if botao.has_meta(&"alvo"):
			botao.pressed.connect(navegar.emit.bind(botao.get_meta(&"alvo")))
