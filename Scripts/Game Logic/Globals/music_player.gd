extends AudioStreamPlayer

var dictionary: MusicDictionaryResource = preload("res://Resources/music.tres")

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	switch_song("menu")

func switch_song(id: String):
	stream = dictionary.song_list.get(id)
	play()
	
