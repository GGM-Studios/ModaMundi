class_name ItemData
extends Resource

enum Type { SHIRT, PANTS, SKIRT, DRESS, SHOES, ACCESSORY }
# Ordem das camadas do AGENTS.md, de trás para frente. O valor define o desenho.
enum Layer { HAIR_BACK, BODY, EAR, HAIR_FRONT, MOUTH, NOSE, EYES, SHOES, BOTTOM, TOP, FULL_LOOK, ACCESSORY }

@export var id: StringName
@export var name_key: String
@export var region: StringName
@export var type: Type
@export var layer: Layer
## Caminho, não Texture2D: a arte só carrega quando a peça é selecionada.
@export_file("*.webp") var art_path: String
## ID da estampa padrão aplicada pelo shader. Vazio = lisa.
@export var texture: StringName
@export var description_key: String
@export var culture_source: String = "[A PREENCHER]"
@export var fame_price: int = 0
## Estado inicial. O desbloqueio durante o jogo fica no save.
@export var unlocked: bool = false
