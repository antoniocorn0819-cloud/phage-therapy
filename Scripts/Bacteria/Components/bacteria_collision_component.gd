class_name BacteriaCollisionComponent extends Area2D

@export var collison_shape: CollisionShape2D

@export var rigidbody : RigidBody2D

@export var collision_radius: float

@export var radius_zero_impulse: float

@export var strength: float = 1

@export var mass: float = 1

func _ready() -> void:
	var circle: CircleShape2D = CircleShape2D.new()
	circle.radius = collision_radius
	collison_shape.shape = circle

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	for area in get_overlapping_areas():
		if area is BacteriaCollisionComponent:
			var other_bacteria_collider: BacteriaCollisionComponent = area
			var displacement: Vector2 = other_bacteria_collider.global_position - global_position
			if displacement.length() == 0:
				displacement = Vector2.from_angle(randf_range(0, 2 * PI))	
			
			var impulse: Vector2 = displacement.normalized() * delta * (strength * (1 - (displacement.length()/radius_zero_impulse)))
			other_bacteria_collider.apply_impulse(impulse)
	


func apply_impulse(impulse: Vector2) -> void:
	rigidbody.linear_velocity += impulse / mass
