class_name BacteriaInfectableComponent extends Area2D

# change preload to constants global, use enums if need to expand

var phage: PackedScene = c.scenes.get("default_phage")

@export var bacteria: Bacteria

var explosion_particles: PackedScene = c.scenes.get("phage_explosion_particles")

@export var BOOT_TIMER: float

const WARN_TIME: float = 0.5


signal infected

signal launch_phage


enum Infection_States {
	none,
	regular,
	warned,
	dormant
}

var current_infection_state: Infection_States = Infection_States.none

var timer


func _ready() -> void:
	area_entered.connect(on_infectable_area_entered)
	timer = BOOT_TIMER


func on_infectable_area_entered(area: Area2D) -> void:
	if area is PhageAttackComponent and bacteria.current_state == Bacteria.States.uninfected:
		var attacking_phage: PhageAttackComponent = area
		if attacking_phage.current_state == attacking_phage.States.active:
			attacking_phage.disable_attack(bacteria)
			on_infection()


func on_infection():
	bacteria.current_state = Bacteria.States.infected
	infected.emit()
	current_infection_state=Infection_States.regular

func _physics_process(delta: float) -> void:
	
	match bacteria.current_state:
		Bacteria.States.infected:
			timer -= delta
			if Input.is_action_just_pressed("ui_accept"):
				launch_phage_local()
				# Return is important, otherwise duplication
				# Cannot be called twice or else bugs happen
				return

	
	match current_infection_state:
		Infection_States.regular:
			if timer < WARN_TIME:
				bacteria.warn_launch()
				current_infection_state = Infection_States.warned
	
	if timer < 0:
		launch_phage_local()
		# Return is important, otherwise duplication
		return


func launch_phage_local() -> void:
	bacteria.current_state = Bacteria.States.dormant
	launch_phage.emit()

func explode(color: Color, direction:Vector2) -> void:
	var particles: CPUParticles2D = explosion_particles.instantiate()
	particles.modulate = color
	particles.emitting = true
	particles.finished.connect(particles.queue_free)
	particles.direction = -1 * direction

	
	get_tree().root.add_child(particles)
	particles.global_position = global_position + (direction*20)
	
