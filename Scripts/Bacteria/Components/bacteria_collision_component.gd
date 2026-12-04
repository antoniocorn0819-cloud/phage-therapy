class_name BacteriaCollisionComponent extends Area2D

@export var collison_shape: CollisionShape2D

@export var collision_radius: float

@export var radius_zero_force: float



func _ready() -> void:
	var circle: CircleShape2D = CircleShape2D.new()
	circle.radius = collision_radius
	collison_shape.shape = circle

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
