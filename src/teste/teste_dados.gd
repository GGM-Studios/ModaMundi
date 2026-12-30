extends Control
# Cena de teste: veste peças, confere os pedidos e mostra o checklist.

var _pecas := BibliotecaDados.carregar("pecas")
var _conjuntos := BibliotecaDados.carregar("conjuntos")
var _texturas := BibliotecaDados.carregar("texturas")
var _pedidos := BibliotecaDados.carregar("pedidos")
var _visual := Visual.new()
var _arte := Control.new()
var _checklist := Label.new()


func _ready() -> void:
	_arte.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_arte)
	_checklist.add_theme_color_override("font_color", Color("382E28"))
	add_child(_checklist)

	var botoes := VBoxContainer.new()
	add_child(botoes)
	botoes.set_anchors_and_offsets_preset(Control.PRESET_CENTER_RIGHT)
	botoes.grow_horizontal = Control.GROW_DIRECTION_BEGIN
	for id: String in _pecas:
		var peca: DadosPeca = _pecas[id]
		_botao(botoes, peca.nome_chave, _visual.vestir.bind(peca))
	for id: String in _conjuntos:
		_botao(botoes, _conjuntos[id].nome_chave, _visual.vestir_conjunto.bind(_conjuntos[id], _pecas))
	_botao(botoes, "TESTE_AMARELO", _pintar_tudo.bind(&"amarelo"))
	_atualizar()


func _botao(pai: Node, chave: String, acao: Callable) -> void:
	var botao := Button.new()
	botao.text = tr(chave)
	botao.pressed.connect(func() -> void:
		acao.call()
		_atualizar())
	pai.add_child(botao)


func _pintar_tudo(cor: StringName) -> void:
	for camada: int in _visual.camadas:
		_visual.pintar(camada, cor)


func _atualizar() -> void:
	for filho in _arte.get_children():
		filho.queue_free()
	for item: Dictionary in _visual.em_ordem():
		var desenho := TextureRect.new()
		desenho.texture = load(item.peca.caminho_arte)
		desenho.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		desenho.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		desenho.set_anchors_preset(Control.PRESET_FULL_RECT)
		_arte.add_child(desenho)

	var linhas: PackedStringArray = []
	for pedido: DadosPedido in _pedidos.values():
		linhas.append(tr(pedido.fala_chave))
		var feito := VerificadorPedido.verificar(pedido, _visual, _texturas)
		for i in feito.size():
			linhas.append("  [%s] %s" % ["x" if feito[i] else " ", tr(pedido.requisitos[i].descricao_chave)])
	_checklist.text = "\n".join(linhas)
