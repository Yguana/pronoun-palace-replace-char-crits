extends Mod


func register_callbacks(helper: CallbackHelper) -> void :
	helper.add_callback(
		Callbacks.REGISTER_CHARACTERS.MOD,
		_register_characters,
		Callbacks.BASE_GAME_PRIORITY.FIRST
	)
	
	helper.add_callback(
		Callbacks.REGISTER_STATUSES.MOD,
		_register_status,
		Callbacks.BASE_GAME_PRIORITY.FIRST
	)
	
	helper.add_callback(
		Callbacks.REGISTER_TILE_DECOR.MOD,
		_register_decor,
		Callbacks.BASE_GAME_PRIORITY.FIRST
	)
	
	helper.add_callback(
		Callbacks.REGISTER_SPELLS.MOD,
		_register_spells,
		Callbacks.BASE_GAME_PRIORITY.FIRST
	)

func _register_characters():
	CharacterRegistry.register(
		self,
		["replace_char_crits_example:infant"],
		load("res://mods/replace_char_crits_example/source/characters/character_data/infant.gd")
	)
	CharacterRegistry.get_data("replace_char_crits_example:infant").set_flag("selectable")

func _register_status():
	StatusRegistry.register(
		self,
		["replace_char_crits_example:green"],
		load("res://mods/replace_char_crits_example/source/tile_status/status_data/green_data.gd")
	)

func _register_decor():
	TileDecorRegistry.register(
		self,
		["replace_char_crits_example:green"],
		load("res://mods/replace_char_crits_example/source/tile/tile_decor/tile_decor_data/green_overlay.gd")
		)

func _register_spells():
	SpellRegistry.register(self, ["replace_char_crits_example:greener"])
