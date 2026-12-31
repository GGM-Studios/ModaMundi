extends "res://src/telas/tela.gd"
# Um botão por camada. Cada toque passa para a próxima opção.

const Camada := DadosPeca.Camada
const PASTAS_PERSONAGEM := {
	Camada.CABELO_TRAS: "cabelo_tras",
	Camada.CORPO: "corpo",
	Camada.CABECA: "cabeca",
	Camada.ORELHA: "orelha",
	Camada.BOCA: "boca",
	Camada.NARIZ: "nariz",
	Camada.OLHOS: "olho",
	Camada.CABELO_FRENTE: "cabelo_frente",
}

var _opcoes := {}  # { camada: [caminhos] }
var _indices := {}  # { camada: posição atual }
var _personagem := PersonagemCamadas.new()


func _ready() -> void:
	super()
	add_child(_personagem)
	_personagem.set_anchors_and_offsets_preset(Control.PRESET_FULL_RECT)
	_personagem.offset_left = 260
	_personagem.offset_right = -260
	_listar_opcoes()

	var corpo := _coluna(Control.PRESET_LEFT_WIDE, 20, 240)
	var roupas := _coluna(Control.PRESET_RIGHT_WIDE, -240, -20)
	for camada: int in Camada.values():
		# O personagem começa com a primeira opção; as roupas começam vazias.
		var do_personagem := PASTAS_PERSONAGEM.has(camada)
		_indices[camada] = 0
		_personagem.definir(camada, _opcoes[camada][0])
		if camada == Camada.CORPO:
			continue  # Manequim fixo: não troca.
		var botao := Button.new()
		botao.custom_minimum_size.y = 48
		botao.text = "IU_CAMADA_" + Camada.keys()[camada]
		botao.disabled = _opcoes[camada].size() < 2
		botao.pressed.connect(_proxima.bind(camada))
		(corpo if do_personagem else roupas).add_child(botao)


# Guarda só caminhos. Nenhuma textura é carregada aqui.
func _listar_opcoes() -> void:
	for camada: int in Camada.values():
		_opcoes[camada] = [] if PASTAS_PERSONAGEM.has(camada) else [""]
	for camada: int in PASTAS_PERSONAGEM:
		var pasta := "res://assets/personagem".path_join(PASTAS_PERSONAGEM[camada])
		for nome in ResourceLoader.list_directory(pasta):
			if nome.ends_with(".webp"):
				_opcoes[camada].append(pasta.path_join(nome))
		_opcoes[camada].sort()
		if _opcoes[camada].is_empty():
			_opcoes[camada].append("")
	var pecas := BibliotecaDados.carregar("pecas")
	var ids := pecas.keys()
	ids.sort()
	for id: String in ids:
		var peca: DadosPeca = pecas[id]
		_opcoes[peca.camada].append(peca.caminho_arte)


func _coluna(ancora: Control.LayoutPreset, esquerda: float, direita: float) -> VBoxContainer:
	var coluna := VBoxContainer.new()
	add_child(coluna)
	coluna.set_anchors_preset(ancora)
	coluna.offset_left = esquerda
	coluna.offset_right = direita
	coluna.offset_top = 150
	coluna.offset_bottom = -20
	coluna.add_theme_constant_override("separation", 8)
	return coluna


func _proxima(camada: int) -> void:
	_indices[camada] = (_indices[camada] + 1) % _opcoes[camada].size()
	_personagem.definir(camada, _opcoes[camada][_indices[camada]])
