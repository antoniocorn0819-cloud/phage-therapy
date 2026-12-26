extends Node

@export var game_over: bool = false

@export var game_over_animation_player: AnimationPlayer

@export var game: GameManager

@export var scientist_sprite: AnimatedSprite2D
@export var round_label: Label

@export var high_score_label: Label
@export var regular_score_label : Label

@export var status_panel: TextureRect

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
	for attribute in GameInitializer.current_atributes:
		match attribute:
			GameInitializer.Attributes.regular:
				GameInitializer.session_high_score = d.data.high_score
			GameInitializer.Attributes.competition:
				scientist_sprite.play("competition")
				round_label.text = str(GameInitializer.current_round)
				status_panel.texture = c.panel_textures.get("competition")
	
	
	b.game_over.connect(initiate_game_over)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if Input.is_action_just_pressed("ui_accept") and game_over == true:
		restart_scene()
		

func initiate_game_over() -> void:
	# High Score??
	if game.round_points > GameInitializer.session_high_score:
		GameInitializer.session_high_score = game.round_points
	
	
	for attribute in GameInitializer.current_atributes:
		match attribute:
			GameInitializer.Attributes.regular:
				
				# all this code is just to choose which doctor pops us
				var percent_high_score: float = 0 
				if d.data.high_score != 0:
					percent_high_score = (game.round_points * 1.0) / GameInitializer.session_high_score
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
						status_panel.texture = c.panel_textures.get("high_score")
				
				# Updating Labels
				d.data.high_score = GameInitializer.session_high_score
				d.save()
				
			GameInitializer.Attributes.competition:
				pass
				
	
	
	regular_score_label.text = str(game.round_points)
	high_score_label.text = str(GameInitializer.session_high_score)
				
	game_over_animation_player.play("game_over")







func _on_again_button_button_down() -> void:
	restart_scene()
	


func restart_scene() -> void:
	for attribute in GameInitializer.current_atributes:
		match attribute:
			GameInitializer.Attributes.regular:
				SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
			GameInitializer.Attributes.competition:
				
				b.register_round.emit(game.round_points)
				
				# basically, runs if next round played is more that total rounds, thats why i'm not using equality
				if GameInitializer.current_round > GameInitializer.total_rounds:
					SceneTransition.change_scene("res://Scenes/Game Composition/Competition/Scorecard.tscn")
					MusicPlayer.switch_song("menu")
				else:
					SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")


func _on_menu_button_button_down() -> void:
	# menu scene transition
	
	# handles saving mostly
	for attribute in GameInitializer.current_atributes:
		match attribute:
			GameInitializer.Attributes.regular:
				d.data.high_score = GameInitializer.session_high_score
				d.save()
				SceneTransition.change_scene("res://Scenes/menu.tscn")
				MusicPlayer.switch_song("menu")
			GameInitializer.Attributes.competition:
				SceneTransition.change_scene("res://Scenes/menu.tscn")
				MusicPlayer.switch_song("menu")
	
	
