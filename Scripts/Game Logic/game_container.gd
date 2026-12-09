extends Node

@export var game_over: bool = false

@export var game_over_animation_player: AnimationPlayer

@export var game: GameManager

@export var high_score_label: Label
@export var regular_score_label : Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	b.game_over.connect(initiate_game_over)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") and game_over == true:
		restart_scene()
		

func initiate_game_over() -> void:
	# High Score??
	if game.round_points > d.high_score:
		d.high_score = game.round_points
		# Trigger High Score
	
	
	# Updating Labels
	regular_score_label.text = str(game.round_points)
	high_score_label.text = str(d.high_score)
	
	game_over_animation_player.play("game_over")
	



func _on_again_button_button_down() -> void:
	restart_scene()

func restart_scene() -> void:
	SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
