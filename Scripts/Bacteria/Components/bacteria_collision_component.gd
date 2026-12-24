class_name BacteriaCollisionComponent extends Area2D

@export var collison_shape: CollisionShape2D

@export var bacteria: Bacteria

@export var collision_radius: float

@export var radius_zero_impulse: float

@export var strength: float = 1

@export var mass: float = 1

var strength_multiplier_for_fade: float = 0

func _ready() -> void:
	var circle: CircleShape2D = CircleShape2D.new()
	circle.radius = collision_radius
	collison_shape.shape = circle
	
	bacteria.state_changed.connect(on_bacteria_state_changed)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	
	# handles getting strength multiplier
	
	match bacteria.current_state:
		Bacteria.States.spawning:
			strength_multiplier_for_fade = (bacteria.LIFETIME-bacteria.timer)/bacteria.READY_TIME
		Bacteria.States.dormant:
			strength_multiplier_for_fade = (bacteria.timer)/bacteria.DORMANT_TIME
	
	
	
	
	
	for area in get_overlapping_areas():
		if area is BacteriaCollisionComponent:
			var other_bacteria_collider: BacteriaCollisionComponent = area
			var displacement: Vector2 = other_bacteria_collider.global_position - global_position
			if displacement.length() == 0:
				displacement = Vector2.from_angle(randf_range(0, 2 * PI))	
			
			var impulse: Vector2 = displacement.normalized() * delta * (strength * (1 - (displacement.length()/radius_zero_impulse))) * strength_multiplier_for_fade
			other_bacteria_collider.apply_impulse(impulse)
	


func on_bacteria_state_changed(new_state: Bacteria.States, old_state: Bacteria.States) -> void:
	match new_state:
		Bacteria.States.uninfected:
			strength_multiplier_for_fade = 1

func apply_impulse(impulse: Vector2) -> void:
	bacteria.linear_velocity += impulse / mass
