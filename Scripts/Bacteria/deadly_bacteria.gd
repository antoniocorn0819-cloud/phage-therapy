extends Bacteria


@export var ring_sprite: Sprite2D
@export var arrow_sprite: Sprite2D

@export var kill_area: Area2D

func post_ready() -> void:
	kill_area.monitorable = false
	set_colors()
	# setting colors

func set_colors() -> void:
	color = _generate_color()
	ring_sprite.self_modulate = color
	
	if is_moving_bacteria:
		arrow_sprite.self_modulate = color
		arrow_sprite.rotation = desired_velocity.angle()


func post_process(delta: float) -> void:
	match current_state:
		States.uninfected:
			kill_area.monitorable = true
		States.dormant:
			kill_area.monitorable = false
