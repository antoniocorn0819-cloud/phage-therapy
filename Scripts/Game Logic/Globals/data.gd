extends Node

var data: SaveDataResource = preload("res://Resources/default_save.tres")

var save_path: String = "res://Resources/save.tres"

func _ready() -> void:
	print("file exists"+str(FileAccess.file_exists(save_path)))
	if FileAccess.file_exists(save_path):
		data = ResourceLoader.load(save_path).duplicate(true)
		print(data.high_score)


func save() -> void:
	print("im saving it")
	print(data.high_score)
	ResourceSaver.save(data, save_path)
	
