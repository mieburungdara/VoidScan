extends ShipState

class_name PatrolState

func enter():
	ship.pick_random_patrol_point()

func update(delta):
	ship.patrol_timer -= delta
	if ship.patrol_timer <= 0:
		ship.pick_random_patrol_point()
		
	var dir = (ship.patrol_target - ship.global_position).normalized()
	ship.rotation = rotate_toward(ship.rotation, dir.angle(), ship.rotation_speed * delta * 0.5)
	ship.velocity += Vector2.RIGHT.rotated(ship.rotation) * ship.acceleration * delta * 0.7
	ship.thruster_node.emitting = true
	
	# Self Defense Scan
	if Engine.get_frames_drawn() % 30 == 0:
		for body in ship.sensor.get_overlapping_bodies():
			if body.is_in_group("ships") and body.faction != ship.faction and body.faction != 0:
				ship.current_target = body
				ship.change_state("ATTACK")
				break
