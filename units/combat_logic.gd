extends Node

# This component handles the complex math for dogfighting and shooting
class_name CombatLogic

var ship: BaseShip = null

func setup(parent_ship: BaseShip):
	ship = parent_ship

func get_maneuver_velocity(delta, target, attack_range, strafe_dir):
	if !is_instance_valid(target): return Vector2.ZERO
	
	var dist = ship.global_position.distance_to(target.global_position)
	var dir_to_target = (target.global_position - ship.global_position).normalized()
	var desired_velocity = Vector2.ZERO
	
	# DECISION: Chase or Orbit?
	if dist > attack_range * 0.8:
		# Chase: Face enemy and move forward
		ship.rotation = rotate_towards(ship.rotation, dir_to_target.angle(), ship.rotation_speed * delta)
		desired_velocity = Vector2.RIGHT.rotated(ship.rotation) * ship.acceleration * delta
	else:
		# Dogfight Orbit: Maneuver to the side
		var orbit_offset = dir_to_target.orthogonal() * strafe_dir * 300.0
		var target_pos = target.global_position + orbit_offset
		var desired_dir = (target_pos - ship.global_position).normalized()
		
		ship.rotation = rotate_towards(ship.rotation, desired_dir.angle(), ship.rotation_speed * delta)
		desired_velocity = Vector2.RIGHT.rotated(ship.rotation) * ship.acceleration * delta
		
	return desired_velocity

func should_shoot(target, attack_range):
	if !is_instance_valid(target): return false
	
	var dist = ship.global_position.distance_to(target.global_position)
	var dir_to_target = (target.global_position - ship.global_position).normalized()
	var angle_to_target = dir_to_target.angle()
	
	# Check if facing target and in range
	var angle_diff = abs(angle_difference(ship.rotation, angle_to_target))
	return angle_diff < 0.3 and dist < attack_range * 1.2

func rotate_towards(current_angle, target_angle, speed):
	return rotate_toward(current_angle, target_angle, speed)
