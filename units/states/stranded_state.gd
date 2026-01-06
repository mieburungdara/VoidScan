extends ShipState

class_name StrandedState

func enter():
	ship.thruster_node.emitting = false
	ship.visual_node.modulate = Color(0.5, 0.5, 0.5)

func update(delta):
	# Just drift slowly to a stop
	ship.velocity = ship.velocity.move_toward(Vector2.ZERO, ship.acceleration * 0.05 * delta)
