extends Node2D

@export var faction: int = 1 # 1 = Red, 2 = Blue
@export var max_defense_units: int = 10
@export var max_patrol_units: int = 3
@export var spawn_interval: float = 0.5

var ship_scene = preload("res://units/fighter.tscn")
var tanker_scene = preload("res://units/tanker.tscn")

# Fleets
var defense_fleet: Array = []
var patrol_fleet: Array = []
var tanker_unit: Node2D = null

# Components
@onready var radar: Area2D = $RadarArea
@onready var radar_visual: Line2D = $RadarVisual
@onready var spawn_point: Marker2D = $SpawnPoint
@onready var timer: Timer = $SpawnTimer

func _ready():
	# Draw Radar Circle Visual
	var points = []
	var segments = 64
	var radius = 1200.0
	for i in range(segments + 1):
		var angle = i * TAU / segments
		points.append(Vector2(cos(angle), sin(angle)) * radius)
	radar_visual.points = points
	
	# Visual setup
	if faction == 1:
		$Visual/Body.color = Color(0.8, 0.2, 0.2)
		radar_visual.default_color = Color(1, 0.2, 0.2, 0.3)
	else:
		$Visual/Body.color = Color(0.2, 0.4, 1.0)
		radar_visual.default_color = Color(0.2, 0.4, 1, 0.3)
		
	# Initial Patrol Spawn
	for i in range(max_patrol_units):
		spawn_ship("patrol")
		
	# Spawn Tanker
	var t = tanker_scene.instantiate()
	t.init_ship(faction, spawn_point.global_position + Vector2(0, 30))
	t.home_base = self
	tanker_unit = t
	get_parent().call_deferred("add_child", t)

func _on_mouse_entered():
	radar_visual.visible = true

func _on_mouse_exited():
	radar_visual.visible = false

func _process(delta):
	clean_fleets() # Remove dead ships from arrays
	radar_logic()
	
	# Animate Station
	if has_node("Visual/RotatingRing"):
		$Visual/RotatingRing.rotation += 0.5 * delta
	if has_node("Visual/CenterDome"):
		# Pulse effect
		$Visual/CenterDome.modulate.a = 0.8 + sin(Time.get_ticks_msec() * 0.005) * 0.2

func clean_fleets():
	defense_fleet = defense_fleet.filter(func(s): return is_instance_valid(s))
	patrol_fleet = patrol_fleet.filter(func(s): return is_instance_valid(s))

func radar_logic():
	# 1. SCAN: Get enemies inside radar
	var targets = []
	for body in radar.get_overlapping_bodies():
		if body.is_in_group("ships") and body.faction != faction and body.faction != 0:
			targets.append(body)
	
	# 2. DEFENSE RESPONSE
	if targets.size() > 0:
		# We have intruders!
		
		# A. Assign targets to ALL owned ships (Defense + Patrol)
		var all_owned_ships = defense_fleet + patrol_fleet
		for ship in all_owned_ships:
			# Only give order if they don't have a target or are just wandering/returning
			if !is_instance_valid(ship.current_target) or ship.current_state == BaseShip.State.RETURN_TO_BASE or ship.current_state == BaseShip.State.PATROL:
				var target = get_closest_target(ship.global_position, targets)
				if ship.has_method("set_order_attack"):
					ship.set_order_attack(target)
		
		# B. Scramble new ships if needed (handled by timer to prevent lag spikes)
		if defense_fleet.size() < max_defense_units and timer.is_stopped():
			timer.start(spawn_interval)
			
	else:
		# No enemies. Recall defense fleet.
		for ship in defense_fleet:
			if ship.current_state != BaseShip.State.RETURN_TO_BASE:
				ship.set_order_return()

func get_closest_target(from_pos: Vector2, target_list: Array):
	var nearest = null
	var min_dist = 999999.0
	for t in target_list:
		var d = from_pos.distance_to(t.global_position)
		if d < min_dist:
			min_dist = d
			nearest = t
	return nearest

func _on_spawn_timer_timeout():
	# Re-check need to spawn
	var targets = []
	for body in radar.get_overlapping_bodies():
		if body.is_in_group("ships") and body.faction != faction and body.faction != 0:
			targets.append(body)
			
	if targets.size() > 0 and defense_fleet.size() < max_defense_units:
		var new_ship = spawn_ship("defense")
		# Immediately assign target
		var t = get_closest_target(spawn_point.global_position, targets)
		if t and new_ship.has_method("set_order_attack"): 
			new_ship.set_order_attack(t)
	else:
		timer.stop()

func spawn_ship(type: String):
	var s = ship_scene.instantiate()
	
	# Spawn at center of station
	s.init_ship(faction, global_position)
	s.home_base = self
	
	# Set launch direction (Towards spawn point / Downwards relative to station)
	# We use the station's spawn point vector relative to center to determine launch angle
	var launch_dir = (spawn_point.global_position - global_position).normalized()
	s.rotation = launch_dir.angle()
	
	# Move s to appear "under" the station visual initially (z-index)
	s.z_index = -1
	
	if type == "patrol":
		s.is_patrol = true
		patrol_fleet.append(s)
		# Orders will be processed after launch state ends
		s.set_order_patrol()
	else:
		s.is_patrol = false
		defense_fleet.append(s)
		
	get_parent().add_child(s)
	return s
