extends TileModifierSpell

func set_status_tooltips():
	if not has_curse(CURSE.CURSED):
		status_tooltips = []
	else:
		status_tooltips = ["replace_char_crits_example:green",TileStatus.CRIT]

func apply_to_tile(_tile: Tile, _real_tile: Tile, _is_preview: bool, _is_preview_update: bool) -> void:
	var to_apply = "replace_char_crits_example:green" if not _tile.has_status("replace_char_crits_example:green") else TileStatus.CRIT
	if has_curse(CURSE.CURSED):
		to_apply = TileStatus.POISON
	
	_tile.add_status(to_apply)
	
	if _is_preview:
		return
	
	_tile.add_poofcloud(_tile.get_color())
	AudioManager.play_sound(Sounds.SPELLS.VARNISH)

func is_tile_selectable(tile: Tile) -> bool:
	return not tile.has_harmful_status() or tile.has_status(TileStatus.POISON)
