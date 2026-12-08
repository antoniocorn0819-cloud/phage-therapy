class_name Bacteria extends RigidBody2D

@export var profile: BacteriaProfileResource

@export var color_1: Color

@export var color_2: Color

@export var fade_timer: float

@export var READY_TIME: float = 0.75

@export var END_FADE_IN_TIME: float = 1

@export var START_FADE_OUT_TIME: float = 3

@export var DORMANT_TIME: float = 1


enum States {
	spawning,
	uninfected,
	infected,
	dormant,
	warned,
}

var is_warned_of_launch: bool = false

signal tally

signal destroyed

@export var current_state: Bacteria.States = Bacteria.States.spawning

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
	modulate.a = 0
	timer = fade_timer
	post_ready()

func _physics_process(delta: float) -> void:
	match current_state:
		States.spawning:
			timer -= delta
			if fade_timer-timer <= END_FADE_IN_TIME:
				modulate.a = (fade_timer-timer)/END_FADE_IN_TIME
			if fade_timer-timer > READY_TIME:
				current_state = States.uninfected
		
		States.uninfected:
			timer -= delta
			
			if fade_timer-timer <= END_FADE_IN_TIME:
				modulate.a = (fade_timer-timer)/END_FADE_IN_TIME
			
			if timer < START_FADE_OUT_TIME:
				modulate.a = timer/START_FADE_OUT_TIME
			
			if timer < DORMANT_TIME:
				current_state = States.dormant
			
		States.infected:
			modulate.a = 1
		States.dormant:
			timer -= delta
			
			if timer < START_FADE_OUT_TIME:
				modulate.a = timer/START_FADE_OUT_TIME
			if timer <= 0 :
				handle_destruction()
	if is_warned_of_launch:
		modulate.r += 1 * delta
		modulate.b -= 1 * delta
		modulate.g -= 1 * delta
	post_process(delta)

func post_process(delta: float) -> void:
	pass

func post_ready() -> void:
	pass

func handle_points() -> void:
	if profile != null:
		tally.emit(profile.points)
		

func handle_destruction():
	if profile != null:
		print("what")
		destroyed.emit(profile)
	queue_free()

func warn_launch():
	is_warned_of_launch=true
