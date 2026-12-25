class_name CompetitionRoundScore extends PanelContainer



func initialize(round_number: int, round_score: int) -> void:
	%"Round Number Label".text = "Round " + str(round_number)
	%"Round Score Label".text = str(round_score)
