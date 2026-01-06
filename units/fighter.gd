extends BaseShip

class_name Fighter

# Fighter Properties
var attack_range: float = 350.0
var damage: float = 10.0
var attack_cooldown: float = 0.4
var current_cooldown: float = 0.0

# Logic Data
var current_target: Node2D = null
var is_patrol: bool = false
var patrol_target: Vector2 = Vector2.ZERO
var patrol_timer: float = 0.0
var strafe_dir: int = 1 

# State Management
var states = {}
var active_state: ShipState = null

@onready var visual_container: Node2D = $VisualContainer
@onready var sensor: Area2D = $SensorArea

func _ready():
	super._ready()
	
	# 1. Setup Combat Logic Component
	var cl = CombatLogic.new()
	cl.name = "CombatLogic"
	cl.setup(self)
	add_child(cl)
	
	# 2. Setup States
	setup_states()
	
	max_speed = randf_range(130.0, 170.0)
	strafe_dir = 1 if randf() > 0.5 else -1

func setup_states():
	states = {
		"ATTACK": AttackState.new(),
		"PATROL": PatrolState.new(),
		"RETURN": ReturnState.new(),
		"STRANDED": StrandedState.new(),
		"LAUNCH": ShipState.new() # Idle state during launch
	}
	
	for state_name in states:
		var state = states[state_name]
		state.setup(self)
		add_child(state)
	
	# Initial State
	change_state("LAUNCH")

func change_state(new_state_name: String):
	if active_state: active_state.exit()
	active_state = states[new_state_name]
	active_state.enter()

func update_appearance():
	if !visual_node: return
	visual_node.color = Color(1, 0.3, 0.3) if faction == 1 else Color(0.3, 0.6, 1)
	if thruster_node:
		thruster_node.color = Color(1, 0.5, 0.2) if faction == 1 else Color(0.2, 0.5, 1)

func execute_state_logic(delta):
	if current_cooldown > 0: current_cooldown -= delta
	visual_container.rotation = sin(Time.get_ticks_msec() * 0.002) * 0.1
	
	# Special case for Launching (managed by BaseShip timer)
	if current_state == State.LAUNCHING:
		if active_state != states["LAUNCH"]: change_state("LAUNCH")
	elif current_state == State.STRANDED:
		if active_state != states["STRANDED"]: change_state("STRANDED")
	
	if active_state:
		active_state.update(delta)

# --- REFACTORED HELPERS ---

func set_order_attack(target):
	if current_fuel > return_threshold:
		current_target = target
		change_state("ATTACK")

func set_order_patrol():
	is_patrol = true
	change_state("PATROL")

func pick_random_patrol_point():
	patrol_target = global_position + Vector2(randf_range(-1000, 1000), randf_range(-1000, 1000))
	patrol_timer = randf_range(5.0, 10.0)

var projectile_scene = preload("res://projectiles/projectile.tscn")
func shoot(target): 
	current_cooldown = attack_cooldown
	var p = projectile_scene.instantiate()
	p.global_position = global_position + Vector2.RIGHT.rotated(rotation) * 20.0 
	p.rotation = rotation
	p.faction = faction
	p.shooter = self
	p.modulate = visual_node.color * 2.0 
	get_parent().add_child(p)
	velocity -= Vector2.RIGHT.rotated(rotation) * 50.0 # Recoil
	
	var tween = create_tween()
	visual_container.position.x = -3.0
	tween.tween_property(visual_container, "position:x", 0.0, 0.1)
