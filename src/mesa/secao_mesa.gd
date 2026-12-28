class_name SecaoMesa
extends Node2D
## Uma folha na mesa. Cada botão leva a outra seção ou ao jogo.

signal secao_solicitada(id: StringName)
signal jogo_solicitado(modo: StringName)

@export var id: StringName
@export var chave_titulo: String
## Seções acessíveis a partir desta.
@export var ligacoes: Array[StringName] = []
## Modos de jogo (cenas dedicadas) acessíveis a partir desta.
@export var modos: Array[StringName] = []
## Seção anterior. Vazio na tela inicial.
@export var voltar_para: StringName

var _botoes: Dictionary[Button, String] = {}

@onready var _titulo: Label = %Titulo
@onready var _lista: VBoxContainer = %Botoes


func _ready() -> void:
	for alvo in ligacoes:
		_adicionar_botao(_chave(alvo), secao_solicitada.emit.bind(alvo))
	for modo in modos:
		_adicionar_botao(_chave(modo), jogo_solicitado.emit.bind(modo))
	if voltar_para:
		_adicionar_botao("IU_COMUM_VOLTAR", secao_solicitada.emit.bind(voltar_para))
	_atualizar_textos()
	definir_ativa(false)


func _notification(aviso: int) -> void:
	if aviso == NOTIFICATION_TRANSLATION_CHANGED and is_node_ready():
		_atualizar_textos()


## Impede que o foco do teclado alcance seções fora da tela.
func definir_ativa(ativa: bool) -> void:
	for botao in _botoes:
		botao.focus_mode = Control.FOCUS_ALL if ativa else Control.FOCUS_NONE
	if ativa and not _botoes.is_empty():
		_botoes.keys()[0].grab_focus()


## Segue IU_<TELA>_<ELEMENTO>.
func _chave(elemento: StringName) -> String:
	return "IU_%s_%s" % [String(id).to_upper(), String(elemento).to_upper()]


func _adicionar_botao(chave: String, ao_pressionar: Callable) -> void:
	var botao := Button.new()
	botao.custom_minimum_size = Vector2(320, 56)
	botao.pressed.connect(ao_pressionar)
	_lista.add_child(botao)
	_botoes[botao] = chave


func _atualizar_textos() -> void:
	_titulo.text = tr(chave_titulo)
	for botao in _botoes:
		botao.text = tr(_botoes[botao])
