class_name Look
extends RefCounted
# Peças vestidas: uma por camada. Vestir substitui a peça da mesma camada.

var pieces: Dictionary = {}  # { ItemData.Layer: ItemData }


func wear(item: ItemData) -> void:
	pieces[item.layer] = item


func wear_outfit(outfit: OutfitData, items: Dictionary) -> void:
	wear(items[outfit.top_id])
	wear(items[outfit.bottom_id])


func sorted_pieces() -> Array:
	var layers := pieces.keys()
	layers.sort()
	return layers.map(func(layer: int) -> ItemData: return pieces[layer])
