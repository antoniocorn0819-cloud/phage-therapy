extends Bacteria


@export var ring_sprite: Sprite2D

@export var kill_area: Area2D

func post_ready() -> void:
	kill_area.monitorable = false
	set_colors()
	# setting colors

func set_colors() -> void:
	ring_sprite.self_modulate = _generate_color()


func post_process(delta: float) -> void:
	match current_state:
		States.uninfected:
			kill_area.monitorable = true
		States.dormant:
			kill_area.monitorable = false
