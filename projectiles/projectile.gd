extends Area2D

var speed: float = 600.0
var damage: float = 10.0
var range_dist: float = 600.0
var travelled: float = 0.0
var faction: int = 0
var shooter: Node2D = null

func _process(delta):
	var step = speed * delta
	position += Vector2.RIGHT.rotated(rotation) * step
	travelled += step
	
	if travelled >= range_dist:
		queue_free()

func _on_body_entered(body):
	if body == shooter: return 
	
	if body.has_method("take_damage"):
		if body.get("faction") != null and body.faction == faction:
			return 
			
		body.take_damage(damage)
		create_impact_effect()
		queue_free()

func create_impact_effect():
	var p = CPUParticles2D.new()
	p.emitting = true
	p.one_shot = true
	p.explosiveness = 1.0
	p.lifetime = 0.2
	p.amount = 10
	p.spread = 180.0
	p.gravity = Vector2.ZERO
	p.initial_velocity_min = 50.0
	p.initial_velocity_max = 100.0
	p.scale_amount_min = 2.0
	p.scale_amount_max = 4.0
	p.color = modulate
	p.global_position = global_position
	get_parent().add_child(p)
	
	var timer = get_tree().create_timer(0.3)
	timer.timeout.connect(p.queue_free)
