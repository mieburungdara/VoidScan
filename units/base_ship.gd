extends CharacterBody2D

class_name BaseShip

enum State { IDLE, PATROL, ATTACK, RETURN_TO_BASE, STRANDED, RESCUE, LAUNCHING }

# Common Properties
@export var faction: int = 0
@export var max_hp: float = 100.0
@export var hp: float = 100.0

# Movement
@export var max_speed: float = 200.0 
@export var acceleration: float = 300.0
@export var rotation_speed: float = 4.0

# Fuel
@export var max_fuel: float = 100.0
@export var current_fuel: float = 100.0
@export var fuel_consumption: float = 2.0 
@export var return_threshold: float = 30.0 

# Launch
var launch_timer: float = 0.0

# References
var home_base: Node2D = null
var current_state = State.IDLE

# Components (To be assigned by children)
var visual_node: Node2D = null
var thruster_node: CPUParticles2D = null

func _ready():
	add_to_group("ships")
	# Setup components if children name them standardly
	if has_node("VisualContainer/Polygon2D"):
		visual_node = $VisualContainer/Polygon2D
	elif has_node("Visual/Body"):
		visual_node = $Visual/Body
		
	if has_node("ThrusterParticles"):
		thruster_node = $ThrusterParticles
		
	update_appearance()

func init_ship(faction_id: int, pos: Vector2):
	faction = faction_id
	position = pos
	hp = max_hp
	current_fuel = max_fuel
	
	# Start in Launch Mode
	current_state = State.LAUNCHING
	launch_timer = 0.8 # Fast launch
	
	# Initial visual scaling
	scale = Vector2(0.1, 0.1)
	var tween = create_tween()
	tween.tween_property(self, "scale", Vector2(1, 1), 0.4)
	
	# DISABLE COLLISION to exit hangar safely
	collision_layer = 0
	collision_mask = 0

func update_appearance():
	# Override in children
	pass

func _physics_process(delta):
	consume_fuel(delta)
	execute_state_logic(delta)
	apply_physics(delta)
	move_and_slide()

func execute_state_logic(delta):
	# Override in children
	pass

func apply_physics(delta):
	if current_state == State.LAUNCHING:
		# Launch Logic (Catapult)
		launch_timer -= delta
		
		# Force movement forward regardless of anything else
		velocity = Vector2.RIGHT.rotated(rotation) * (max_speed * 3.0) # Very fast catapult
		
		if launch_timer <= 0:
			current_state = State.IDLE 
			# RE-ENABLE COLLISION
			collision_layer = 1
			collision_mask = 1
	else:
		# SPEED LIMITER (Normal)
		if velocity.length() > max_speed:
			velocity = velocity.normalized() * max_speed

func consume_fuel(delta):
	if current_state == State.STRANDED or current_state == State.IDLE or current_state == State.LAUNCHING:
		return 
		
	current_fuel -= fuel_consumption * delta
	
	if current_fuel <= 0:
		current_fuel = 0
		if current_state != State.STRANDED:
			current_state = State.STRANDED
			on_stranded()

	elif current_fuel <= return_threshold and current_state != State.RETURN_TO_BASE and current_state != State.RESCUE:
		set_order_return()

func on_stranded():
	if visual_node:
		visual_node.modulate = Color(0.5, 0.5, 0.5)

func set_order_return():
	current_state = State.RETURN_TO_BASE

func receive_fuel(amount):
	current_fuel += amount
	if visual_node: visual_node.modulate = Color(1, 1, 1)
	if current_state == State.STRANDED:
		set_order_return()

func take_damage(amount):
	hp -= amount
	flash_damage()
	if hp <= 0:
		die()

func flash_damage():
	if visual_node:
		visual_node.modulate = Color(3, 3, 3) 
		var tween = create_tween()
		tween.tween_property(visual_node, "modulate", Color(1,1,1), 0.1)

func die():
	queue_free()
