extends CanvasLayer

@export var sfx_slider: Slider

@export var music_slider: Slider

@export var main_menu: Control

@export var options_menu: Control

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print(AudioServer.get_bus_volume_linear(1))
	sfx_slider.value = AudioServer.get_bus_volume_linear(2)
	music_slider.value = AudioServer.get_bus_volume_linear(1)
	


# Called every frame. 'delta' is the elapsed time since the previous frame.



func _on_texture_button_button_down() -> void:
	SceneTransition.change_scene("res://Scenes/Game Composition/Game_Container.tscn")
	MusicPlayer.switch_song("infect")



func _on_music_slider_drag_ended(value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(1, music_slider.value)



func _on_sfx_slider_drag_ended(value_changed: bool) -> void:
	AudioServer.set_bus_volume_linear(2, sfx_slider.value)
	s.play_sound("explode")



# handling swapping menus


func _on_options_button_button_down() -> void:
	options_menu.visible=true
	main_menu.visible=false





func _on_close_options_button_down() -> void:
	main_menu.visible=true
	options_menu.visible=false
