class_name Phage extends RigidBody2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func handle_infection():
	b.phage_count_changed.emit(-1)
	queue_free()

func handle_death():
	b.phage_count_changed.emit(-1)
	b.phage_killed.emit()
	queue_free()
