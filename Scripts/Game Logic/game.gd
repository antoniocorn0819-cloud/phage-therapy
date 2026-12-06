extends Node2D

@export var bacteria_manager: BacteriaManager

@export var bacteria_profile_array_resource: BacteriaProfileArrayResource


var temp_timer: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bacteria_manager.spawn_wave(10, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.fodder))


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	temp_timer += delta
	if temp_timer > 1:
		temp_timer = 0
		bacteria_manager.spawn_wave(3, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.fodder))
		bacteria_manager.spawn_wave(2, bacteria_profile_array_resource.dictionary.get(c.BacteriaTypes.deadly))
