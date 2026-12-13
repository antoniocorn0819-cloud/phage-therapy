extends AudioStreamPlayer

var dictionary: MusicDictionaryResource = preload("res://Resources/music.tres")
@export var animation: AnimationPlayer

signal start_play

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	stream = dictionary.song_list.get("menu")
	play()

func switch_song(id: String):
	animation.play("change_track")
	await start_play
	stream = dictionary.song_list.get(id)
	play()
	animation.play("fade_in")

func emit_start_play_signal():
	start_play.emit()
