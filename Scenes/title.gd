extends TextureRect


var initial_position: Vector2

var velocity: Vector2

@export var RANDOM_ACCELERATION: float = 150

@export var INWARD_ACCELERATION: float = 15

@export var DRAG: float = 1


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	position = initial_position


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity += ((RANDOM_ACCELERATION*Vector2.from_angle(randf_range(0, 2*PI))) - (INWARD_ACCELERATION*(position-initial_position))) * delta
	
	velocity -= velocity*DRAG * delta
	position += velocity * delta
