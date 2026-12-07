extends Node

@export var game_over_animation_player: AnimationPlayer

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	b.game_over.connect(play_game_over_animation)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func play_game_over_animation() -> void:
	game_over_animation_player.play("game_over")
	# SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
