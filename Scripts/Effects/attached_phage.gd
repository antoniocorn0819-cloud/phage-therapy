class_name AttachedPhage extends AnimatedSprite2D

@export var attached_phage_explosion_particles: PackedScene

func explode(direction: Vector2) -> void:
	var particles: GPUParticles2D = attached_phage_explosion_particles.instantiate()
	particles.emitting = true
	particles.finished.connect(particles.queue_free)
	particles.process_material.direction = Vector3(-direction.x, -direction.y, 0)

	
	get_tree().root.add_child(particles)
	particles.global_position = global_position + (direction*20)
	
