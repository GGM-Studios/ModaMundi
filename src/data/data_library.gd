class_name DataLibrary
extends RefCounted

const ITEMS_DIR := "res://data/items"
const OUTFITS_DIR := "res://data/outfits"
const REQUESTS_DIR := "res://data/requests"


static func load_items() -> Dictionary:
	return _load_dir(ITEMS_DIR, func(res: Resource) -> bool: return res is ItemData)


static func load_outfits() -> Dictionary:
	return _load_dir(OUTFITS_DIR, func(res: Resource) -> bool: return res is OutfitData)


static func load_requests() -> Dictionary:
	return _load_dir(REQUESTS_DIR, func(res: Resource) -> bool: return res is RequestData)


# Retorna { id: Resource }.
static func _load_dir(dir: String, is_valid: Callable) -> Dictionary:
	var result := {}
	# list_directory funciona no build exportado, onde os arquivos são remapeados.
	for file in ResourceLoader.list_directory(dir):
		if not (file.ends_with(".tres") or file.ends_with(".res")):
			continue
		var res := load(dir.path_join(file))
		if res == null or not is_valid.call(res):
			push_error("Invalid resource: %s/%s" % [dir, file])
		elif res.id == &"" or result.has(res.id):
			push_error("Empty or duplicate id: %s/%s" % [dir, file])
		else:
			result[res.id] = res
	return result
