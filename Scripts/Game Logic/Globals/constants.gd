extends Node

enum BacteriaTypes {
	fodder,
	deadly,
}


var scenes: Dictionary[String, PackedScene] = {
	"default_phage": preload("res://Scenes/Phage/defualt_phage.tscn"),
	"phage_explosion_particles": preload("res://Scenes/Special Effects/phage_explosion.tscn"),
	"phage_explosion_animation": preload("res://Scenes/Special Effects/phage_explosion_animation.tscn"),
	"bacterial_explosion_particles": preload("res://Scenes/Special Effects/bacterial_explosion.tscn"),
	"round_score_panel": preload("res://Scenes/Game Composition/Competition/Round Score.tscn"),
}
