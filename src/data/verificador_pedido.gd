class_name VerificadorPedido
extends RefCounted


# Um booleano por requisito. Uma peça pode cumprir vários.
static func verificar(pedido: DadosPedido, visual: Visual, texturas: Dictionary) -> Array[bool]:
	var resultado: Array[bool] = []
	for requisito in pedido.requisitos:
		resultado.append(visual.em_ordem().any(
				func(item: Dictionary) -> bool: return _atende(requisito, item, texturas)))
	return resultado


static func _atende(r: Requisito, item: Dictionary, texturas: Dictionary) -> bool:
	var peca: DadosPeca = item.peca
	var textura: DadosTextura = texturas.get(item.textura)
	return ((r.tipo == -1 or r.tipo == peca.tipo)
			and (r.subtipo == &"" or r.subtipo == peca.subtipo)
			and (r.regiao == &"" or r.regiao == peca.regiao)
			and (r.cor == &"" or r.cor == item.cor)
			and (r.textura == "" or r.textura == item.textura)
			and (r.regiao_textura == &"" or (textura != null and textura.regiao == r.regiao_textura)))
