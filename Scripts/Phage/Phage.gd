class_name Phage extends RigidBody2D


enum States {
	alive,
	dead
}
var current_state: States = States.alive

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func handle_infection():
	# No change
	match current_state:
		States.alive:
			current_state = States.dead
			queue_free()

func handle_death():
	match current_state:
		States.alive:
			# print("phage killed")
			b.phage_count_changed.emit(-1)
			b.phage_killed.emit()
			current_state = States.dead
			queue_free()
