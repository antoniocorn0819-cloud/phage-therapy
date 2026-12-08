class_name game_manager extends Node2D

@export var score_label: Label

@export var bacteria_manager: BacteriaManager

@export var bacteria_profile_array_resource: BacteriaProfileArrayResource

var round_points: int = 0
var temp_timer: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bacteria_manager.tally.connect(add_points)
	bacteria_manager.spawn_wave(8, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.fodder))
	bacteria_manager.spawn_wave(3, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.deadly))
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	
	temp_timer += delta
	if temp_timer > 2:
		temp_timer = 0
		bacteria_manager.spawn_wave(2, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.fodder))
		bacteria_manager.spawn_wave(1, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.deadly))

func add_points(points:int) -> void:
	round_points += points
	update_score()


func update_score():
	score_label.text = str(round_points)
