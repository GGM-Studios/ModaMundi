class_name PersonagemCamadas
extends Control
# Personagem em camadas: canvas único de 1488x2104 e todas as peças em (0,0).
# A arte só é carregada quando selecionada.

const CANVAS := Vector2(1488, 2104)

var _nos: Array[TextureRect] = []


func _ready() -> void:
	mouse_filter = Control.MOUSE_FILTER_IGNORE
	var tela := Control.new()
	tela.name = "Canvas"
	tela.size = CANVAS
	tela.mouse_filter = Control.MOUSE_FILTER_IGNORE
	add_child(tela)
	# A ordem dos filhos segue o enum Camada: de trás para frente.
	for nome: String in DadosPeca.Camada.keys():
		var no := TextureRect.new()
		no.name = nome.to_pascal_case()
		no.size = CANVAS
		no.mouse_filter = Control.MOUSE_FILTER_IGNORE
		tela.add_child(no)
		_nos.append(no)
	resized.connect(_ajustar)
	_ajustar()


## Caminho vazio deixa a camada sem peça e solta a textura anterior.
func definir(camada: DadosPeca.Camada, caminho: String) -> void:
	_nos[camada].texture = null if caminho.is_empty() else load(caminho) as Texture2D


# Escala o canvas inteiro. As peças nunca são ajustadas uma a uma.
func _ajustar() -> void:
	var tela: Control = get_node("Canvas")
	var fator := minf(size.x / CANVAS.x, size.y / CANVAS.y)
	tela.scale = Vector2(fator, fator)
	tela.position = (size - CANVAS * fator) / 2.0
