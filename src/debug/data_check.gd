extends Control
# Cena de teste: lista os dados, veste as peças liberadas e testa o vestido.

var _items: Dictionary
var _look := Look.new()
var _art := Control.new()


func _ready() -> void:
	_items = DataLibrary.load_items()
	var outfits := DataLibrary.load_outfits()
	var requests := DataLibrary.load_requests()
	var lines: PackedStringArray = ["items: %d | outfits: %d | requests: %d" % [_items.size(), outfits.size(), requests.size()]]

	_art.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(_art)
	for item: ItemData in _items.values():
		lines.append("%s | %s" % [item.id, tr(item.name_key)])
		if item.unlocked:
			_look.wear(item)
	for request: RequestData in requests.values():
		lines.append("%s | %s" % [request.id, tr(request.dialog_key)])
	_draw_look()

	var label := Label.new()
	label.text = "\n".join(lines)
	label.add_theme_color_override("font_color", Color("382E28"))
	add_child(label)
	print(label.text)

	var button := Button.new()
	button.text = tr("DEBUG_WEAR_DRESS")
	button.set_anchors_and_offsets_preset(Control.PRESET_BOTTOM_LEFT)
	button.pressed.connect(func() -> void:
		_look.wear_outfit(outfits[&"ph_dress"], _items)
		_draw_look())
	add_child(button)


# Só carrega a arte das peças vestidas.
func _draw_look() -> void:
	for child in _art.get_children():
		child.queue_free()
	for item: ItemData in _look.sorted_pieces():
		var rect := TextureRect.new()
		rect.texture = load(item.art_path)
		rect.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
		rect.stretch_mode = TextureRect.STRETCH_KEEP_ASPECT_CENTERED
		rect.set_anchors_preset(Control.PRESET_FULL_RECT)
		_art.add_child(rect)
