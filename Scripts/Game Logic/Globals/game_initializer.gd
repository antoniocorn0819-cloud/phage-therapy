extends Node


enum Attributes {
	regular,
	competition,
	random_seed,
	set_seed,
	custom,
}

var current_atributes: Array[Attributes]

var current_round: int = 0
var total_rounds: int = 0

var score_array: Array

var session_high_score: int = 0

var set_seed: String = "test"


func _ready() -> void:
	# parameter of score
	b.register_round.connect(advance_round)
	
	
	# To test, i'm going to initialize a competition


func advance_round(score: int) -> void:
	current_round += 1
	score_array.append(score)
	print(score_array)


func initiate_standard() -> void:
	current_atributes = [Attributes.regular, Attributes.random_seed]

func initiate_competition(entered_seed: String, entered_rounds: int) -> void:
	score_array = []
	current_round = 1
	total_rounds = entered_rounds
	set_seed = entered_seed
	current_atributes = [Attributes.competition, Attributes.set_seed]
