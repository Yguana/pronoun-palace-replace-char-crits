extends TurnEndTriggerStatusData

# Code taken from virus_data.gd

func register_callbacks(helper: CallbackHelper) -> void:
	helper.add_callback(
		Callbacks.TILE_BOARD_BATTLE_END.REMOVE,
		remove_green_tiles,
		Callbacks.BASE_GAME_PRIORITY.FIRST
	)
	
	helper.add_callback(
		Callbacks.TILE_GET_POOF_COLOR.BASE_STATUS,
		_check_for_poofcolor,
		Callbacks.BASE_GAME_PRIORITY.SECOND
	)

func _check_for_poofcolor(color: Color, tile_info: TileInfo, original_color: Color) -> Color:
	if tile_info.statuses.has("replace_char_crits_example:green"):
		if tile_info.is_type(Tile.TileType.DAMAGE):
			return Globals.TILE_DEBOSS_COLOR[TileStatus.POISON][0]
		else:
			return Globals.TILE_DEBOSS_COLOR[TileStatus.POISON][1]
	
	return color

func remove_green_tiles(tile_board: TileBoard) -> void:
	var tiles = get_tiles(tile_board)
	
	if tiles.is_empty():
		return

	await trigger_tiles_remove(tile_board, tiles)
	await Game.timeout(tile_board.TURN_END_STEP_DELAY)
