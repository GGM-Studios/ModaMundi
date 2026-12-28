class_name DadosPedido
extends Resource

enum Tipo { PRINCIPAL, SECUNDARIO }

@export var id: String
@export var tipo: Tipo
@export var regiao: StringName
@export var fala_chave: String
@export var requisitos: Array[Requisito] = []
@export var recompensa_fama: int = 0
@export var libera_apos: Array[String] = []
