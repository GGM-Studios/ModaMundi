class_name Requisito
extends Resource
# Campos vazios (ou tipo -1) são ignorados. Os preenchidos valem para a mesma peça.

@export var descricao_chave: String
@export_enum("qualquer:-1", "superior:0", "inferior:1", "casaco:2", "calcado:3", "acessorio:4") var tipo: int = -1
@export var subtipo: StringName
@export var regiao: StringName
@export var cor: StringName
@export var textura: String
@export var regiao_textura: StringName
