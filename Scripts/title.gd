extends Node

func _ready() -> void:
	$Label3.text = "Fastest Time: " + str(GameManager.getBestScore())

func _on_tutorial_pressed() -> void:
	pass

func _on_start_pressed() -> void:
	GameManager.resetGame()
	get_tree().change_scene_to_file("res://Scenes/someLevel.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
