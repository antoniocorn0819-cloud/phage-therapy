extends Phage


var momentum_transfer_percentage: float = 0.15

@export var phage_attack_component: PhageAttackComponent
var attached_phage_scene: PackedScene = preload("res://Scenes/Special Effects/attached_phage.tscn")
var phage_explosion_scene: PackedScene = c.scenes.get("phage_explosion_animation")

@export var hitbox: Area2D
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	phage_attack_component.attach_phage.connect(attach_phage)
	hitbox.body_entered.connect(on_touch_wall)
	hitbox.area_entered.connect(on_touch_area)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass



func attach_phage(bacteria: Bacteria):
	
	bacteria.linear_velocity += linear_velocity * momentum_transfer_percentage
	
	# Code that handles creating dead attatchment.
	
	var attached_phage: AttachedPhage = attached_phage_scene.instantiate()
	attached_phage.transform = transform
	attached_phage.z_index = -3
	bacteria.add_child(attached_phage)
	# Important
	bacteria.attached_phage = attached_phage
	
	# attached_phage.rotation = (attached_phage.rotation + (attached_phage.global_position - bacteria.global_position - ).angle())/2
	# try and rework rotation
	
	attached_phage.global_position = global_position
	attached_phage.self_modulate = Color.WHITE
	
	s.play_sound("attach")
	handle_infection()


func on_touch_wall(body: Node):
	explode(linear_velocity.normalized())
	handle_death()

func on_touch_area(area: Node):
	explode(linear_velocity.normalized())
	handle_death()

var phage_explosion_particles: PackedScene = c.scenes.get("phage_explosion_particles")

func explode(direction: Vector2) -> void:
	var particles: CPUParticles2D = phage_explosion_particles.instantiate()
	particles.emitting = true
	particles.finished.connect(particles.queue_free)
	particles.direction = -1 * direction
	
	var explosion_animation: AnimatedSprite2D = phage_explosion_scene.instantiate()
	explosion_animation.global_position = global_position
	
	
	s.play_sound("explode")
	get_tree().root.add_child(particles)
	get_tree().root.add_child(explosion_animation)
	particles.global_position = global_position + (direction*20)
