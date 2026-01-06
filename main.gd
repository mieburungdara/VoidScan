extends Node2D

var station_scene = preload("res://structures/station.tscn")

@onready var camera = $Camera2D
@onready var info_label = $CanvasLayer/InfoLabel

# Camera settings
var zoom_target: Vector2 = Vector2(0.5, 0.5) # Zoom out by default for station view
var zoom_speed: float = 5.0

func _ready():
	randomize()
	print("Space RTS Initialized. Left Click: Red Station, Right Click: Blue Station.")

func _process(delta):
	process_camera(delta)
	process_input()
	update_ui()

func update_ui():
	var ships = get_tree().get_nodes_in_group("ships")
	var red_ships = 0
	var blue_ships = 0
	for s in ships:
		if is_instance_valid(s):
			if s.faction == 1: red_ships += 1
			elif s.faction == 2: blue_ships += 1
			
	info_label.text = "Units: %d\nRed: %d | Blue: %d" % [ships.size(), red_ships, blue_ships]

func process_input():
	if Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		spawn_station(1, get_global_mouse_position())
	elif Input.is_mouse_button_pressed(MOUSE_BUTTON_RIGHT):
		spawn_station(2, get_global_mouse_position())

var last_spawn_time = 0.0
func spawn_station(faction: int, pos: Vector2):
	# Cooldown for spawning stations to prevent overlap spam
	var now = Time.get_ticks_msec()
	if now - last_spawn_time < 500: return
	last_spawn_time = now
	
	var s = station_scene.instantiate()
	s.faction = faction
	s.position = pos
	add_child(s)

func process_camera(delta):
	var move_vec = Vector2.ZERO
	if Input.is_key_pressed(KEY_W): move_vec.y -= 1
	if Input.is_key_pressed(KEY_S): move_vec.y += 1
	if Input.is_key_pressed(KEY_A): move_vec.x -= 1
	if Input.is_key_pressed(KEY_D): move_vec.x += 1
	
	camera.position += move_vec * 1000 * delta * (1.0 / camera.zoom.x)
	camera.zoom = camera.zoom.lerp(zoom_target, zoom_speed * delta)

func _unhandled_input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoom_target *= 1.1
		elif event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoom_target *= 0.9
		zoom_target.x = clamp(zoom_target.x, 0.1, 5.0)
		zoom_target.y = clamp(zoom_target.y, 0.1, 5.0)