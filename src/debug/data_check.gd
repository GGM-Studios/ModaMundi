extends Control
# Cena de teste: lista os dados e desenha as peças desbloqueadas.


func _ready() -> void:
	var items := DataLibrary.load_items()
	var requests := DataLibrary.load_requests()
	var lines: PackedStringArray = ["items: %d | requests: %d" % [items.size(), requests.size()]]

	var sorted := items.values()
	sorted.sort_custom(func(a: ItemData, b: ItemData) -> bool: return a.layer < b.layer)
	for item: ItemData in sorted:
		lines.append("%s | %s" % [item.id, tr(item.name_key)])
		if item.unlocked:
			_add_art(item.art_path)
	for request: RequestData in requests.values():
		lines.append("%s | %s" % [request.id, tr(request.dialog_key)])

	var label := Label.new()
	label.text = "\n".join(lines)
	label.add_theme_color_override("font_color", Color("382E28"))
	add_child(label)
	print(label.text)


func _add_art(path: String) -> void:
	var art := TextureRect.new()
	art.texture = load(path)
	art.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
	art.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
	art.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(art)
