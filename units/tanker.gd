extends BaseShip

class_name Tanker

# Tanker Specifics
var rescue_target: Node2D = null
var refuel_range: float = 60.0

func _ready():
	super._ready() # Base setup
	max_speed = 120.0
	acceleration = 150.0
	rotation_speed = 2.0

func update_appearance():
	if !visual_node: return
	if faction == 1:
		visual_node.color = Color(0.8, 0.4, 0.2) 
	else:
		visual_node.color = Color(0.2, 0.8, 0.4) 

func execute_state_logic(delta):
	# Tanker State Machine override
	match current_state:
		State.IDLE:
			logic_idle()
		State.RESCUE:
			logic_rescue(delta)
		State.RETURN_TO_BASE:
			logic_return(delta)
		State.LAUNCHING:
			pass # Base handles movement
			
	if thruster_node: thruster_node.emitting = velocity.length() > 10.0

func logic_idle():
	velocity = velocity.move_toward(Vector2.ZERO, acceleration * 0.016)
	
	# Scan for stranded ships
	var ships = get_tree().get_nodes_in_group("ships")
	var closest_stranded = null
	var min_dist = 99999.0
	
	for s in ships:
		if is_instance_valid(s) and s.faction == faction:
			if s.current_state == State.STRANDED:
				var d = global_position.distance_to(s.global_position)
				if d < min_dist:
					min_dist = d
					closest_stranded = s
	
	if closest_stranded:
		rescue_target = closest_stranded
		current_state = State.RESCUE

func logic_rescue(delta):
	if !is_instance_valid(rescue_target) or rescue_target.current_state != State.STRANDED:
		current_state = State.RETURN_TO_BASE
		return
		
	var dist = global_position.distance_to(rescue_target.global_position)
	
	if dist < refuel_range:
		velocity = velocity.move_toward(Vector2.ZERO, acceleration * delta)
		perform_refuel(rescue_target)
		current_state = State.IDLE 
	else:
		var dir = (rescue_target.global_position - global_position).normalized()
		rotation = rotate_toward(rotation, dir.angle(), rotation_speed * delta)
		velocity += Vector2.RIGHT.rotated(rotation) * acceleration * delta

func logic_return(delta):
	if !is_instance_valid(home_base): return
	
	var dist = global_position.distance_to(home_base.spawn_point.global_position)
	if dist < 100.0:
		current_state = State.IDLE
		velocity = Vector2.ZERO
		return
		
	var dir = (home_base.spawn_point.global_position - global_position).normalized()
	rotation = rotate_toward(rotation, dir.angle(), rotation_speed * delta)
	velocity += Vector2.RIGHT.rotated(rotation) * acceleration * delta

func perform_refuel(target):
	var line = Line2D.new()
	line.points = [Vector2.ZERO, to_local(target.global_position)]
	line.width = 4.0
	line.default_color = Color(1, 1, 0)
	add_child(line)
	
	var tween = create_tween()
	tween.tween_property(line, "width", 0.0, 1.0)
	tween.tween_callback(line.queue_free)
	
	target.receive_fuel(50.0)
