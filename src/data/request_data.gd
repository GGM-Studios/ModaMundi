class_name RequestData
extends Resource

enum Type { MAIN, SECONDARY }

@export var id: StringName
@export var type: Type
@export var region: StringName
@export var dialog_key: String
@export var fame_reward: int = 0

@export_group("Requirements")
@export var required_regions: Array[StringName] = []
@export var required_types: Array[ItemData.Type] = []
## Cor e textura valem em qualquer peça do look.
@export var required_colors: Array[StringName] = []
@export var required_textures: Array[StringName] = []
