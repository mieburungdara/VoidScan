extends ShipState

class_name AttackState

var combat_ai: CombatLogic

func enter():
	combat_ai = ship.get_node("CombatLogic")

func update(delta):
	if !is_instance_valid(ship.current_target) or ship.current_target.hp <= 0:
		if ship.is_patrol:
			ship.change_state("PATROL")
		else:
			ship.change_state("RETURN")
		return

	# Movement logic via CombatLogic
	ship.velocity += combat_ai.get_maneuver_velocity(delta, ship.current_target, ship.attack_range, ship.strafe_dir)
	ship.thruster_node.emitting = true
	
	# Shooting logic
	if ship.current_cooldown <= 0 and combat_ai.should_shoot(ship.current_target, ship.attack_range):
		ship.shoot(ship.current_target)
