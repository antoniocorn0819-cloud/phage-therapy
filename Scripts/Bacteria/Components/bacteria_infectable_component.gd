class_name BacteriaInfectableComponent extends Area2D

@export var phage: PackedScene

@export var bacteria: Bacteria

@export var explosion_particles: PackedScene

signal infected

signal launch_phage


enum States {
	uninfected,
	infected,
	dormant
}

var current_state: States = States.uninfected



func _ready() -> void:
	area_entered.connect(on_infectable_area_entered)


func on_infectable_area_entered(area: Area2D) -> void:
	if area is PhageAttackComponent and current_state == States.uninfected:
		var attacking_phage: PhageAttackComponent = area
		if attacking_phage.current_state == attacking_phage.States.active:
			attacking_phage.disable_attack(bacteria)
			current_state = States.infected
			infected.emit()


func _physics_process(delta: float) -> void:
	
	match current_state:
		States.infected:
			if Input.is_action_just_pressed("ui_accept"):
				launch_phage.emit()
				current_state = States.dormant

func explode(color: Color, direction:Vector2) -> void:
	var particles: GPUParticles2D = explosion_particles.instantiate()
	particles.modulate = color
	particles.emitting = true
	particles.finished.connect(particles.queue_free)
	particles.process_material.direction = Vector3(-direction.x, -direction.y, 0)

	
	get_tree().root.add_child(particles)
	particles.global_position = global_position + (direction*20)
	
