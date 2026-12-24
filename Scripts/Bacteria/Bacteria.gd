class_name Bacteria extends RigidBody2D

@export var profile: BacteriaProfileResource

@export var color_1: Color

@export var color_2: Color

@export var LIFETIME: float

@export var READY_TIME: float = 0.75

@export var DORMANT_TIME: float = 1

@export var END_FADE_IN_TIME: float = 1

@export var START_FADE_OUT_TIME: float = 3

@export var WALL_TIME_SCALE: float = 50

@export var ring_sprite: AnimatedSprite2D

# uses signal based system to run code when states change
enum States {
	spawning,
	uninfected,
	infected,
	dormant,
}

signal state_changed

@export var current_state: Bacteria.States = Bacteria.States.spawning


enum Fade_States {
	fading_in,
	full,
	fading_out,
	infected,
}

signal visual_fade_state_changed

var current_visual_state: Fade_States = Fade_States.fading_in


var is_moving_bacteria: bool = false

var desired_velocity: Vector2 = Vector2(0, 0)

signal tally

signal destroyed

@export var ACCELERATION: float = 100



var attached_phage: AttachedPhage = null

var has_touched_wall: bool = false

var timer: float

var color: Color = Color.WHITE
# Called when the node enters the scene tree for the first time.
func _generate_color() -> Color:
	return Color(randf_range(color_1.r, color_2.r),randf_range(color_1.g, color_2.g),randf_range(color_1.b, color_2.b),randf_range(color_1.a, color_2.a))

# Called every frame. 'delta' is the elapsed time since the previous frame.
func set_colors():
	pass

func _ready() -> void:
	state_changed.connect(on_state_changed_backend)
	state_changed.connect(on_state_changed)
	
	visual_fade_state_changed.connect(on_visual_fade_state_changed_backend)
	
	# main purpose is to initialize that one bacteria that starts infected
	change_state(current_state)
	change_visual_fade_state(current_visual_state)
	
	
	timer = LIFETIME
	post_ready()
	
	

func _physics_process(delta: float) -> void:
	
	# for moving bacteria
	
	if is_moving_bacteria and current_state != States.spawning and States.dormant != States.spawning:
		linear_velocity = Vector2(move_toward(linear_velocity.x, desired_velocity.x, delta * ACCELERATION), move_toward(linear_velocity.y, desired_velocity.y, delta * ACCELERATION))
	
	
	
	
	
	match current_state:
		States.spawning:
			timer -= delta
	
			if LIFETIME-timer > READY_TIME:
				change_state(States.uninfected)
		
		States.uninfected:
			timer -= delta
			
			# deals with wall stuff
			if get_colliding_bodies().size() > 0 and timer > START_FADE_OUT_TIME:
				timer -= delta * WALL_TIME_SCALE
				if timer < START_FADE_OUT_TIME:
					timer=START_FADE_OUT_TIME
				
			# important, 
			
			
			if timer <= DORMANT_TIME:
				change_state(States.dormant)
			
		States.infected:
			modulate.a = 1
		States.dormant:
			timer -= delta
			
			if timer <= 0 :
				# pretty sure unifected
				handle_destruction()
	
	match current_visual_state:
		Fade_States.fading_in:
			modulate.a = (LIFETIME-timer)/END_FADE_IN_TIME
			
			if LIFETIME-timer >= END_FADE_IN_TIME:
				change_visual_fade_state(Fade_States.full)
			
		Fade_States.full:
			if timer <= START_FADE_OUT_TIME:
				change_visual_fade_state(Fade_States.fading_out)
		Fade_States.fading_out:
			modulate.a = timer/START_FADE_OUT_TIME
		
		Fade_States.infected:
			pass
	post_process(delta)


func change_state(new_state: States) -> void:
	var old_state: States = current_state
	current_state = new_state
	state_changed.emit(new_state, old_state)

func change_visual_fade_state(new_state: Fade_States) -> void:
	var old_state: Fade_States = current_visual_state
	current_visual_state = new_state
	visual_fade_state_changed.emit(new_state, old_state)

func on_state_changed(new_state: States, old_state: States) -> void:
	pass

# Handles state change logic that is consistent for every bacteria
func on_state_changed_backend(new_state: States, old_state: States) -> void:
	match new_state:
		States.uninfected:
			ring_sprite.play("initiate")
		States.infected:
			change_visual_fade_state(Fade_States.infected)
		States.dormant:
			ring_sprite.play("fade")

func on_visual_fade_state_changed_backend(new_state: Fade_States, old_state: Fade_States) -> void:
	match new_state:
		Fade_States.fading_in:
			modulate.a = 0
		Fade_States.full:
			modulate.a = 1
		Fade_States.infected:
			modulate.a = 1




func post_process(delta: float) -> void:
	pass

func post_ready() -> void:
	pass

func handle_points() -> void:
	if profile != null:
		tally.emit(profile.points)
		



func handle_destruction():
	if profile != null:
		destroyed.emit(profile)
	
	match current_state:
		States.infected:
			# print("bacteria demolished with phage")
			b.phage_count_changed.emit(-1)
	queue_free()
