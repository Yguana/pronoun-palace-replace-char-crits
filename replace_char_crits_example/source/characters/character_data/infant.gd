extends CharacterData


func get_ghost_texture() -> Texture2D:
	var path: = "res://mods/replace_char_crits_example/arte/infant_ghost.png"
	return load(path)


func get_icon_hv_frames(_trans: bool) -> Vector2i:
	return Vector2i(1, 2)

func get_speech_bubble_frame_coords() -> Vector2i:
	return Vector2i(3, 1)


func get_icon_texture(_trans: bool) -> Texture2D:
	var path: = "res://mods/replace_char_crits_example/arte/select_icons.png"
	return load(path)


func get_character_select_spell() -> String:
	return "replace_char_crits_example:greener"

func get_nobody_string_group() -> String:
	return "nobody/infant"
