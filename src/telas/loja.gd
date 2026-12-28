extends Control
## Placeholder da loja.

signal navegar(alvo: StringName)


func _ready() -> void:
	%Titulo.text = tr("IU_LOJA_TITULO")
	%Voltar.text = tr("IU_COMUM_VOLTAR")
	%Voltar.pressed.connect(navegar.emit.bind(&"voltar"))
	%Voltar.grab_focus()
