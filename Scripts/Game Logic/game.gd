class_name GameManager extends Node2D

@export var score_label: Label

@export var bacteria_manager: BacteriaManager

var bacteria_profile_array_resource: BacteriaProfileArrayResource = preload("res://Resources/bacteria_profile_array.tres")

@export var SEED_RESET_INTERVAL: float = 3

@export var moving_percentage: float = 0.3

@export var inital_infectable_spawn_cap: int = 15
@export var initial_hazard_spawn_cap: int = 13


var seed_reset_timer: float = 0

var round_points: int = 0

var infectable_wave: NewWaveResource

var hazard_wave: NewWaveResource

var main_seed: int = 0

var master_randomizer: RandomNumberGenerator
var infectable_randomizer: RandomNumberGenerator
var hazard_randomizer: RandomNumberGenerator


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bacteria_manager.tally.connect(add_points)
	
	infectable_wave = generate_new_infectable_wave()
	hazard_wave = generate_new_hazard_wave()
	
	bacteria_manager.infectable_spawn_cap = inital_infectable_spawn_cap
	bacteria_manager.hazard_spawn_cap = initial_hazard_spawn_cap
	
	
	
	
	master_randomizer = RandomNumberGenerator.new()
	
	
	for attribute in GameInitializer.current_atributes:
		match attribute:
			GameInitializer.Attributes.set_seed:
				master_randomizer.seed = GameInitializer.set_seed.hash()
			GameInitializer.Attributes.random_seed:
				master_randomizer.seed = randi()
	
	
	
	infectable_randomizer = RandomNumberGenerator.new()
	infectable_randomizer.seed = master_randomizer.randi()
	
	hazard_randomizer = RandomNumberGenerator.new()
	hazard_randomizer.seed = master_randomizer.randi()
	
	seed_reset_timer = SEED_RESET_INTERVAL
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	# generate new waves
	
	if bacteria_manager.infectable_spawn_count + infectable_wave.spawn_cap_value <= bacteria_manager.infectable_spawn_cap:
		bacteria_manager.spawn_wave(infectable_wave, infectable_randomizer)
		infectable_wave = generate_new_infectable_wave()
	
	if bacteria_manager.hazard_spawn_count + hazard_wave.spawn_cap_value <= bacteria_manager.hazard_spawn_cap:
		bacteria_manager.spawn_wave(hazard_wave, hazard_randomizer)
		hazard_wave = generate_new_hazard_wave()
	
	seed_reset_timer -= delta
	
	# re randomizes the seeds so in line with time
	# may cause memory leak, fix
	
	if seed_reset_timer <= 0:
		seed_reset_timer = SEED_RESET_INTERVAL
		
		infectable_randomizer = RandomNumberGenerator.new()
		infectable_randomizer.seed = master_randomizer.randi()
	
		hazard_randomizer = RandomNumberGenerator.new()
		hazard_randomizer.seed = master_randomizer.randi()
	

func add_points(points:int) -> void:
	round_points += points
	update_score()


func generate_new_infectable_wave() -> NewWaveResource:
	var wave: NewWaveResource = NewWaveResource.new()
	wave.profile = bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.fodder)
	wave.spawn_count = 5
	wave.moving_percentage = moving_percentage
	wave.spawn_cap_value = wave.spawn_count * wave.profile.infectable_spawn_cap_value
	
	return wave


func generate_new_hazard_wave() -> NewWaveResource:
	var wave: NewWaveResource = NewWaveResource.new()
	wave.profile = bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.deadly)
	wave.spawn_count = 5
	wave.moving_percentage = moving_percentage
	wave.spawn_cap_value = wave.spawn_count * wave.profile.infectable_spawn_cap_value
	
	return wave


func update_score():
	if score_label != null:
		score_label.text = str(round_points)
