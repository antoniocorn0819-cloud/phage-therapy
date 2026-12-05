class_name Bacteria extends RigidBody2D

@export var color_1: Color

@export var color_2: Color

var attached_phage: AttachedPhage = null

var color: Color = Color.WHITE
# Called when the node enters the scene tree for the first time.
func _generate_color() -> Color:
	return Color(randf_range(color_1.r, color_2.r),randf_range(color_1.g, color_2.g),randf_range(color_1.b, color_2.b),randf_range(color_1.a, color_2.a))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func set_colors():
	pass
