class_name DadosPeca
extends Resource

enum Tipo { SUPERIOR, INFERIOR, CASACO, CALCADO, ACESSORIO }
# De trás para frente. O valor define a ordem de desenho.
enum Camada { CABELO_TRAS, CORPO, CABECA, ORELHA, BOCA, NARIZ, OLHOS, CABELO_FRENTE, CALCADO, INFERIOR, SUPERIOR, CASACO, ACESSORIO }

@export var id: String
@export var nome_chave: String
@export var regiao: StringName
@export var tipo: Tipo
@export var subtipo: StringName
@export var camada: Camada
## Caminho, não Texture2D: a arte só carrega quando a peça é vestida.
@export_file("*.webp") var caminho_arte: String
@export_file("*.webp") var caminho_icone: String
## ID da textura padrão. Vazio = lisa.
@export var textura: String
@export var descricao_chave: String
@export var fonte_cultural: String = "[A PREENCHER]"
@export var preco_fama: int = 0
@export var desbloqueada_inicial: bool = false
