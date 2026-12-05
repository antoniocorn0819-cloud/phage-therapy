class_name Bacteria extends RigidBody2D

@export var color_1: Vector4

@export var color_2: Vector4

var color: Color = Color.WHITE
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	color = Color(randf_range(color_1.x, color_2.x),randf_range(color_1.y, color_2.y),randf_range(color_1.z, color_2.z),randf_range(color_1.w, color_2.w))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
