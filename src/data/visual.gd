class_name Visual
extends RefCounted
# Uma peça por camada. Vestir substitui a peça da mesma camada.

var camadas: Dictionary = {}  # { camada: { "peca", "cor", "textura" } }


func vestir(peca: DadosPeca, cor: StringName = &"") -> void:
	camadas[peca.camada] = { "peca": peca, "cor": cor, "textura": peca.textura }


func vestir_conjunto(conjunto: DadosConjunto, pecas: Dictionary) -> void:
	vestir(pecas[conjunto.superior_id])
	vestir(pecas[conjunto.inferior_id])


func pintar(camada: int, cor: StringName) -> void:
	camadas[camada].cor = cor


func aplicar_textura(camada: int, textura: String) -> void:
	camadas[camada].textura = textura


# Itens vestidos, de trás para frente.
func em_ordem() -> Array:
	var chaves := camadas.keys()
	chaves.sort()
	return chaves.map(func(c: int) -> Dictionary: return camadas[c])
