extends Node

func _ready() -> void:
	var score = GameManager.getBestScore()
	if score >= 299:
		$Label3.text = "Fastest Score: " + str(score) + "!\nGood job seeing the bigger picture!"
	else:
		$Label3.text = "Fastest Score: " + str(score) + "\nYour score this round: " + str(GameManager.getScore())

func _on_tutorial_pressed() -> void:
	pass

func _on_start_pressed() -> void:
	GameManager.resetGame()
	get_tree().change_scene_to_file("res://Scenes/someLevel.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
