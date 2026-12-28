extends SecaoMesa
## Folha de opções: seleção de idioma.

const IDIOMAS := {
	"pt_BR": "IU_OPCOES_IDIOMA_PT",
	"en": "IU_OPCOES_IDIOMA_EN",
}


func _ready() -> void:
	super()
	var grupo := ButtonGroup.new()
	var indice := 0
	for idioma: String in IDIOMAS:
		_adicionar_botao(IDIOMAS[idioma], TranslationServer.set_locale.bind(idioma))
		var botao: Button = _lista.get_child(-1)
		botao.toggle_mode = true
		botao.button_group = grupo
		botao.button_pressed = TranslationServer.get_locale().begins_with(idioma.left(2))
		_lista.move_child(botao, indice)
		indice += 1
	_atualizar_textos()
	definir_ativa(false)
