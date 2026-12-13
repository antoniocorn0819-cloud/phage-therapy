extends Node

@export var game_over: bool = false

@export var game_over_animation_player: AnimationPlayer

@export var game: GameManager

@export var scientist_sprite: AnimatedSprite2D

@export var high_score_label: Label
@export var regular_score_label : Label

@export var status_panel: TextureRect

var high_score_texture: Texture2D = preload("res://Assets/Visual/UI/high score panel.png")

const PERCENT_DISSAPOINTING: float = 0.1

const PERCENT_OK: float = 0.7


enum Ending {
	dissapointed,
	ok,
	great,
	high_score,
}

var current_ending: Ending = Ending.dissapointed

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	b.game_over.connect(initiate_game_over)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") and game_over == true:
		restart_scene()
		

func initiate_game_over() -> void:
	# High Score??
	
	
	var percent_high_score: float = 0 
	if d.data.high_score != 0:
		percent_high_score = (game.round_points * 1.0) /d.data.high_score
	else:
		percent_high_score = 2
	
	
	
	
	if percent_high_score <= PERCENT_DISSAPOINTING:
		current_ending = Ending.dissapointed
	elif percent_high_score <= PERCENT_OK:
		current_ending = Ending.ok
		
	elif percent_high_score <= 1:
		current_ending = Ending.great
	elif percent_high_score > 1:
		current_ending = Ending.high_score
		d.data.high_score = game.round_points
	
	
	# Trigger High Score
	match current_ending:
		Ending.dissapointed:
			scientist_sprite.play("dissapointed")
		Ending.ok:
			scientist_sprite.play("ok")
		Ending.great:
			scientist_sprite.play("great")
		Ending.high_score:
			scientist_sprite.play("high_score")
			status_panel.texture = high_score_texture
	
	# Updating Labels
	regular_score_label.text = str(game.round_points)
	high_score_label.text = str(d.data.high_score)
	
	game_over_animation_player.play("game_over")
	
	d.save()






func _on_again_button_button_down() -> void:
	restart_scene()


func restart_scene() -> void:
	SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")


func _on_menu_button_button_down() -> void:
	# menu scene transition
	SceneTransition.change_scene("res://Scenes/menu.tscn")
	MusicPlayer.switch_song("menu")
