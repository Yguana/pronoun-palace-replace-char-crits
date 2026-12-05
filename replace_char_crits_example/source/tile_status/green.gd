extends Status


# Code taken from bruise.gd

var green_overlay: TileDecor
var frame: int = 0

func apply() -> void:
	frame = Game.random.randi_range(0, 2)

func get_sprite_frame() -> int:
		return Globals.TileStatusFrame[TileStatus.POISON]

func setup_tile() -> void:
	green_overlay = tile_sprite.add_decoration("replace_char_crits_example:green")

func update_decor() -> void:
	green_overlay.sprite.frame = frame

func cleanup_tile() -> void:
	green_overlay.remove()

func get_save_data():
	return frame


func load_save_data(_frame):
	frame = _frame
