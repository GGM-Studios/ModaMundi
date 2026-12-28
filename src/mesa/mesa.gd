extends Node2D
## Mesa dos menus: cena única onde a câmera desliza entre seções.

signal jogo_solicitado(modo: StringName)

const SECAO_INICIAL := &"inicio"

@export var segundos_deslize := 0.6

var _secoes: Dictionary[StringName, SecaoMesa] = {}
var _atual: SecaoMesa
var _animacao: Tween

@onready var _camera: Camera2D = $Camera


func _ready() -> void:
	for secao: SecaoMesa in $Secoes.get_children():
		_secoes[secao.id] = secao
		secao.secao_solicitada.connect(ir_para)
		secao.jogo_solicitado.connect(jogo_solicitado.emit)
	ir_para(SECAO_INICIAL, false)


func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("ui_cancel") and _atual.voltar_para:
		ir_para(_atual.voltar_para)


## Desliza a câmera até uma seção. Também usado ao voltar do jogo.
func ir_para(id: StringName, animar := true) -> void:
	if not _secoes.has(id):
		push_error("Unknown desk section: %s" % id)
		return
	if _atual:
		_atual.definir_ativa(false)
	_atual = _secoes[id]
	_atual.definir_ativa(true)
	if _animacao:
		_animacao.kill()
	if not animar:
		_camera.position = _atual.position
		return
	_animacao = create_tween().set_trans(Tween.TRANS_SINE).set_ease(Tween.EASE_IN_OUT)
	_animacao.tween_property(_camera, "position", _atual.position, segundos_deslize)
