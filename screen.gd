extends CanvasLayer


func show_result(won: bool, score: int) -> void:
	$Start.hide()
	$Score.visible = won

	if won:
		$Title.text = "You Win"
		$Title.modulate = Color("b2f568")
		$Score.text = "Score: %d" % score
	else:
		$Title.text = "Game Over"
		$Title.modulate = Color("ff897d")

	show()
