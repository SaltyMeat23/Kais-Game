extends CanvasLayer

@onready var score_label = $ScoreLabel

func update_score(value: int):
	score_label.text = "Coins: " + str(value)
