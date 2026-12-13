class_name AttachedPhage extends AnimatedSprite2D

var attached_phage_explosion_particles: PackedScene = c.scenes.get("phage_explosion_particles")

func explode(direction: Vector2) -> void:
	var particles: CPUParticles2D = attached_phage_explosion_particles.instantiate()
	particles.emitting = true
	particles.finished.connect(particles.queue_free)
	particles.direction = -1 * direction

	
	get_tree().root.add_child(particles)
	particles.global_position = global_position + (direction*20)
	
