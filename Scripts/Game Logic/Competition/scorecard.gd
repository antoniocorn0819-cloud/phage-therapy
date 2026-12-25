extends CanvasLayer

@export var round_score_panel_container: Control
@export var average_score_label: Label

var round_score_panel_scene: PackedScene = c.scenes.get("round_score_panel")

func _ready() -> void:
	if GameInitializer.total_rounds == GameInitializer.score_array.size():
		for child in round_score_panel_container.get_children():
			child.queue_free()
		var i: int = 0
		
		# float to avoid weird rounding shit
		var total_score: float = 0
		
		while i < GameInitializer.total_rounds:
			var new_panel: CompetitionRoundScore = round_score_panel_scene.instantiate()
			new_panel.initialize(i+1, GameInitializer.score_array[i])
			round_score_panel_container.add_child(new_panel)
			total_score += GameInitializer.score_array[i]
			i += 1
			
		
		var average_score = total_score / GameInitializer.total_rounds
		average_score_label.text = str(snapped(average_score, 0.01))
		

func transition() -> void:
	SceneTransition.change_scene("res://Scenes/menu.tscn")




func _on_exit_button_button_down() -> void:
	transition()
