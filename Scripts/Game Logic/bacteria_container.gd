class_name BacteriaManager extends Node2D

# wont have very much control, but rather will be an interface for the big game script
# main complication is going to be spawning things
# and keeping track once things die


signal tally

var infectable_spawn_count: int = 0
var hazard_spawn_count:int = 0
var phage_count: int = 1

var infectable_spawn_cap: int = 15
var hazard_spawn_cap: int = 15

var horizontal_spawn_range: Vector2 = Vector2(30, 610)
var vertical_spawn_range: Vector2 = Vector2(30, 290)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	b.phage_count_changed.connect(on_change_phage_count)
	b.phage_killed.connect(on_phage_killed)

func random_position() -> Vector2:
	return Vector2(randf_range(horizontal_spawn_range.x, horizontal_spawn_range.y), randf_range(vertical_spawn_range.x, vertical_spawn_range.y))


func spawn_wave(count: int, profile: BacteriaProfileResource) -> void:
	for i in count:
		# iterates i times
		var new_bacteria: Bacteria = profile.scene.instantiate()
		new_bacteria.global_position = random_position()
		new_bacteria.profile = profile
		infectable_spawn_count += profile.infectable_spawn_cap_value
		hazard_spawn_count += profile.hazard_spawn_cap_value
		
		new_bacteria.destroyed.connect(on_bacteria_destroyed)
		new_bacteria.tally.connect(on_tally)
		
		add_child(new_bacteria)

func on_change_phage_count(change:int):
	phage_count += change
	print("phage_count" + str(phage_count))

func on_phage_killed():
	if phage_count <= 0:
		b.game_over.emit()

func on_bacteria_destroyed(profile: BacteriaProfileResource):
	infectable_spawn_count -= profile.infectable_spawn_cap_value
	hazard_spawn_count -= profile.hazard_spawn_cap_value
	# print(str(infectable_spawn_count) + ", " + str(hazard_spawn_count))

func on_tally(points: int):
	tally.emit(points)
