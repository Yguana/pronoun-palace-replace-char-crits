extends "res://source/main.gd"

# Code copied from Xander's Framework mod. This is to allow this mod to be compatible with it.

func has_red_letter_spell():
	for spell in player.get_spells():
		if spell.id in CharacterLoader.custom_spell_upgrades.values() or spell.secret_id in CharacterLoader.custom_spell_upgrades.values():
			return true
	
	return false 

func fill_spell_pool():
	super()
	if not ModLoader.has_mod("framework"):
		return
	if has_red_letter_spell():
		remove_spell_from_pool(SPELLS.RED_LETTER)
