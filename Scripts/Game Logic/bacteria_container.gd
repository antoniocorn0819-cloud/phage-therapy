class_name BacteriaManager extends Node2D

# wont have very much control, but rather will be an interface for the big game script
# main complication is going to be spawning things
# and keeping track once things die


signal tally

@export var game: GameManager

const ANGLE_RANGE = PI/3

var infectable_spawn_count: int = 0
var hazard_spawn_count:int = 0
var phage_count: int = 1

var infectable_spawn_cap: int = 15
var hazard_spawn_cap: int = 13

var horizontal_spawn_range: Vector2 = Vector2(30, 610)
var vertical_spawn_range: Vector2 = Vector2(30, 290)


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	b.phage_count_changed.connect(on_change_phage_count)
	b.phage_killed.connect(on_phage_killed)

func random_position(randomizer: RandomNumberGenerator) -> Vector2:
	return Vector2(randomizer.randf_range(horizontal_spawn_range.x, horizontal_spawn_range.y), randomizer.randf_range(vertical_spawn_range.x, vertical_spawn_range.y))

func random_edge_data(randomizer: RandomNumberGenerator) -> Vector3:
	# choose sides equally
	var returning_vector: Vector3 = Vector3.ZERO
	
	var random_value_on_edge: float = randomizer.randf_range(0, 2*(horizontal_spawn_range.length() + vertical_spawn_range. length()))
	if 0 <= random_value_on_edge and random_value_on_edge <= horizontal_spawn_range.length(): 
		#top horizontal
		returning_vector.y = vertical_spawn_range.x
		returning_vector.x = randomizer.randf_range(horizontal_spawn_range.x, horizontal_spawn_range.y)
		returning_vector.z = (PI)/2 + ANGLE_RANGE*randomizer.randf()
		
	elif horizontal_spawn_range.length() <= random_value_on_edge and random_value_on_edge <= (horizontal_spawn_range.length() + vertical_spawn_range.length()):
		returning_vector.y = randomizer.randf_range(vertical_spawn_range.x, vertical_spawn_range.y)
		returning_vector.x = horizontal_spawn_range.y
		returning_vector.z = (PI) + ANGLE_RANGE*randomizer.randf()
		
	elif (horizontal_spawn_range.length() + vertical_spawn_range.length()) <= random_value_on_edge and random_value_on_edge <= ((2*horizontal_spawn_range.length()) + vertical_spawn_range.length()):
		returning_vector.y = randomizer.randf_range(vertical_spawn_range.x, vertical_spawn_range.y)
		returning_vector.x = horizontal_spawn_range.x
		returning_vector.z = ANGLE_RANGE*randomizer.randf()
		
	elif ((2*horizontal_spawn_range.length()) + vertical_spawn_range.length()) <= random_value_on_edge and random_value_on_edge <= 2*(horizontal_spawn_range.length() + vertical_spawn_range. length()):
		#left vertical vertical
		returning_vector.y = vertical_spawn_range.y
		returning_vector.x = randomizer.randf_range(horizontal_spawn_range.x, horizontal_spawn_range.y)
		returning_vector.z = (PI*3)/2 + ANGLE_RANGE*randomizer.randf()
	
	
	return returning_vector

func spawn_wave(wave: NewWaveResource, randomizer: RandomNumberGenerator) -> void:
	for i in wave.spawn_count:
		# iterates i times
		var new_bacteria: Bacteria = wave.profile.scene.instantiate()
		
		new_bacteria.profile = wave.profile
		infectable_spawn_count += wave.profile.infectable_spawn_cap_value
		hazard_spawn_count += wave.profile.hazard_spawn_cap_value
		
		new_bacteria.destroyed.connect(on_bacteria_destroyed)
		new_bacteria.tally.connect(on_tally)
		
		# get moving johns working
		
		if randomizer.randf()<=wave.moving_percentage:
			# moving code
			var moving_data_vector: Vector3 = random_edge_data(randomizer)
			new_bacteria.desired_velocity = 100 * Vector2.from_angle(moving_data_vector.z)
			new_bacteria.global_position = Vector2(moving_data_vector.x, moving_data_vector.y)
			new_bacteria.is_moving_bacteria = true
			# print(moving_data_vector)
		else:
			new_bacteria.global_position = random_position(randomizer)
		
		
		
		add_child(new_bacteria)

func on_change_phage_count(change:int):
	phage_count += change
	# print("phage_count" + str(phage_count))

func on_phage_killed():
	if phage_count <= 0:
		b.game_over.emit()

func on_bacteria_destroyed(profile: BacteriaProfileResource):
	infectable_spawn_count -= profile.infectable_spawn_cap_value
	hazard_spawn_count -= profile.hazard_spawn_cap_value
	# print(str(infectable_spawn_count) + ", " + str(hazard_spawn_count))

func on_tally(points: int):
	tally.emit(points)
