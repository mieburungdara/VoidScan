extends ShipState

class_name ReturnState

func update(delta):
	if !is_instance_valid(ship.home_base):
		ship.queue_free()
		return
		
	var target_pos = ship.home_base.global_position
	var dist = ship.global_position.distance_to(target_pos)
	
	if dist < 60.0:
		ship.queue_free() # Docked
		return
		
	var dir = (target_pos - ship.global_position).normalized()
	ship.rotation = rotate_toward(ship.rotation, dir.angle(), ship.rotation_speed * delta)
	ship.velocity += Vector2.RIGHT.rotated(ship.rotation) * ship.acceleration * delta
	ship.thruster_node.emitting = true
