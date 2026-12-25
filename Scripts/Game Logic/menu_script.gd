extends CanvasLayer

@export var sfx_slider: Slider

@export var music_slider: Slider

@export var main_menu: UI_State

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(AudioServer.get_bus_volume_linear(1))
	sfx_slider.value = AudioServer.get_bus_volume_linear(2)
	music_slider.value = AudioServer.get_bus_volume_linear(1)
	
	main_menu.enter()


# Called every frame. 'delta' is the elapsed time since the previous frame.




	



func _on_music_slider_drag_ended(value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(1, music_slider.value)



func _on_sfx_slider_drag_ended(value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(2, sfx_slider.value)
	s.play_sound("explode")



# handling swapping menus

# for standard gamemode
func _on_standard_button_button_down() -> void:
	GameInitializer.initiate_standard()
	SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
	MusicPlayer.switch_song("infect")
