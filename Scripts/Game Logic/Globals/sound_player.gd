extends Node

var sounds: SoundDictionary = preload("res://Resources/sound_dict.tres")

func play_sound(key: String, volume_multiplier: float = 1, pitch_multiplier: float = 1):
	
	
	var player = AudioStreamPlayer.new()
	var sound_profile : SoundResource = sounds.sound_dictionary.get(key)
	
	# pick random audiostream
	
	# invalid property = no key associated
	player.stream = sound_profile.sound_list.pick_random()
	
	player.volume_linear = 1 * volume_multiplier * sound_profile.volume_multiplier
	
	player.pitch_scale = randf_range(sound_profile.pitch_range.x, sound_profile.pitch_range.y) * pitch_multiplier
	
	player.bus = "Sound"
	
	player.finished.connect(player.queue_free)
	get_tree().root.add_child(player)
	player.play()
