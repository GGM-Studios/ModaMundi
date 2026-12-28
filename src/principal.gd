extends Node

const MESA := preload("res://src/mesa/mesa.tscn")
const TELAS_JOGO := {
	&"modo_livre": "res://src/telas/modo_livre.tscn",
	&"modo_pedidos": "res://src/telas/modo_pedidos.tscn",
	&"loja": "res://src/telas/loja.tscn",
}
## Nomes emitidos pela mesa, ligados às telas de jogo.
const MODOS_MESA := {
	&"livre": &"modo_livre",
	&"pedidos": &"modo_pedidos",
	&"loja": &"loja",
}
const SECOES_MESA: Array[StringName] = [&"inicio", &"menu", &"jogar", &"galeria", &"opcoes", &"sobre"]

var _id_atual: StringName
var _atual: Node
var _historico: Array[StringName] = []


func _ready() -> void:
	TranslationServer.set_locale("pt_BR")
	_mostrar_mesa(&"inicio")


func _ao_navegar(alvo: StringName) -> void:
	if alvo == &"voltar":
		if _historico.is_empty():
			_mostrar_mesa(&"jogar")
		else:
			_mostrar_tela(_historico.pop_back())
	elif TELAS_JOGO.has(alvo):
		if _id_atual:
			_historico.append(_id_atual)
		_mostrar_tela(alvo)
	elif SECOES_MESA.has(alvo):
		_mostrar_mesa(alvo)
	else:
		push_error("Unknown screen: %s" % alvo)


func _ao_solicitar_jogo(modo: StringName) -> void:
	_ao_navegar(MODOS_MESA.get(modo, modo))


func _mostrar_mesa(secao: StringName) -> void:
	_historico.clear()
	var mesa := MESA.instantiate()
	mesa.jogo_solicitado.connect(_ao_solicitar_jogo)
	_trocar(mesa, &"")
	mesa.ir_para(secao, false)


func _mostrar_tela(id: StringName) -> void:
	var tela: Node = load(TELAS_JOGO[id]).instantiate()
	tela.navegar.connect(_ao_navegar)
	_trocar(tela, id)


func _trocar(proxima: Node, id: StringName) -> void:
	if _atual:
		remove_child(_atual)
		_atual.queue_free()
	_id_atual = id
	_atual = proxima
	add_child(_atual)
