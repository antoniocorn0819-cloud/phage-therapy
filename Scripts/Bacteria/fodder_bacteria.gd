extends Bacteria

const LAUNCH_VELOCITY = 300

@export var infectable_component: BacteriaInfectableComponent

@export var bacteria: Bacteria

@export var death_particles: PackedScene # Needs to be GPU particles


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	infectable_component.launch_phage.connect(launch_phage)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	match infectable_component.current_state:
		infectable_component.States.infected:
			pass


func launch_phage():
	var mouse_displacement: Vector2 = get_global_mouse_position() - global_position
	var new_phage: Phage = infectable_component.phage.instantiate()
	new_phage.global_position = global_position
	new_phage.linear_velocity = mouse_displacement.normalized() * LAUNCH_VELOCITY
	new_phage.rotation = mouse_displacement.angle()
	get_tree().root.add_child(new_phage)
	
	# killing stage
	infectable_component.explode(Color.WHITE, mouse_displacement.normalized())
	queue_free()
