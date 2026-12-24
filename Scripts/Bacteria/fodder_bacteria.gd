extends Bacteria

const LAUNCH_VELOCITY = 300

@export var infectable_component: BacteriaInfectableComponent

@export var bacteria: Bacteria

var death_particles: PackedScene = c.scenes.get("bacterial_explosion_particles") # Needs to be CPU particles


@export var arrow_sprite: Sprite2D

@export var inner_phage_sprite: AnimatedSprite2D

# Called when the node enters the scene tree for the first time.
func post_ready() -> void:
	

	
	
	set_colors()
	infectable_component.launch_phage.connect(launch_phage)


# setting colors
func set_colors():
	color = _generate_color()
	ring_sprite.self_modulate = color
	
	if is_moving_bacteria:
		arrow_sprite.self_modulate = color
		arrow_sprite.rotation = desired_velocity.angle()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func post_process(delta: float) -> void:
	match current_state:
		States.infected:
			var mouse_displacement: Vector2 = get_global_mouse_position() - global_position
			inner_phage_sprite.rotation = mouse_displacement.angle()
	
	
	match infectable_component.current_infection_state:
		infectable_component.Infection_States.warned:
			modulate.r += 1 * delta
			modulate.b -= 1 * delta
			modulate.g -= 1 * delta
	
	# pass on colors
	


func launch_phage():
	var mouse_displacement: Vector2 = get_global_mouse_position() - global_position
	var new_phage: Phage = infectable_component.phage.instantiate()
	new_phage.global_position = global_position
	new_phage.linear_velocity = mouse_displacement.normalized() * LAUNCH_VELOCITY
	new_phage.rotation = mouse_displacement.angle()
	get_tree().root.add_child(new_phage)
	# print("phage launched")
	b.phage_count_changed.emit(1)
	
	s.play_sound("shoot")
	s.play_sound("clank")
	
	# killing stage
	handle_points()
	
	# implement the phage explosion particles
	infectable_component.explode(color, mouse_displacement.normalized())
	
	if attached_phage != null:
		attached_phage.explode(mouse_displacement.normalized())
	
	handle_destruction()

func on_state_changed(new_state: States, old_state: States) -> void:
	match new_state:
		States.infected:
			inner_phage_sprite.play("infected") 
