extends UI_State

@export var seed_box: TextEdit

@export var rounds_number_box: TextEdit



func _on_competition_start_button_button_down() -> void:
	if (not rounds_number_box.text.is_valid_int()) or (not rounds_number_box.text.to_int() > 0):
		s.play_sound("clank", 2, 0.4)
		return
	
	
	GameInitializer.initiate_competition(seed_box.text, rounds_number_box.text.to_int())
	SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
	MusicPlayer.switch_song("infect")
