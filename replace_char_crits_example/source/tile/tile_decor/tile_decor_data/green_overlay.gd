extends TileDecorData

func get_scene_path() -> String:
	return get_folder_path().path_join("green_overlay.tscn")


func get_relative_string_path() -> String:
	return "strings/status"


func get_relative_folder_path() -> String:
	return "/source/tile/tile_decor"
