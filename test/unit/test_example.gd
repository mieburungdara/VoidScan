extends GutTest

func test_factions_defined():
	var fighter = load("res://units/fighter.gd").new()
	assert_property(fighter, "faction", 0, 0)
	fighter.free()

func test_ship_states_enum():
	# Memastikan enum State memiliki entitas yang kita butuhkan
	assert_ne(BaseShip.State.LAUNCHING, null, "LAUNCHING state should exist")
	assert_ne(BaseShip.State.STRANDED, null, "STRANDED state should exist")
