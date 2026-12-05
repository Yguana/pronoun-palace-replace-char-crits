extends Player

func _init():
	id = "replace_char_crits_example:infant"
	starting_spells = ["replace_char_crits_example:greener"]

func get_gender():
	if is_trans():
		return Gender.FEMALE
	else:
		return Gender.MALE

func get_crit_chance() -> Dictionary:
	var crit_chance = {
		"REPLACE_CRIT_WITH": "replace_char_crits_example:green"
	}
	crit_chance.merge(Globals.CRIT_CHANCE[CHARACTERS.LEXICOGRAPHER])
	return crit_chance
