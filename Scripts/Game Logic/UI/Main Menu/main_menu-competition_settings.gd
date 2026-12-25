extends UI_State

@export var seed_box: TextEdit




func _on_competition_start_button_button_down() -> void:
	GameInitializer.initiate_competition()
	SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
	MusicPlayer.switch_song("infect")
