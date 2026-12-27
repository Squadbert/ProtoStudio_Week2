extends Node

var oldBestTimer:float = 300.0
var currentTimer:float = 300.0
var bestScore:int = 0
var currentLevel:int = 1
var lost:bool = false

func _process(_delta: float) -> void:
	if currentTimer > 300:
		lost = true
		get_tree().change_scene_to_file("res://Scenes/title.tscn")

func resetGame():
	currentTimer = 0.0
	currentLevel = 1
	lost = false

func addToTimer(time:float):
	currentTimer += time

func getBestScore():
	#Check if new score
	if oldBestTimer > currentTimer && !lost:
		oldBestTimer = currentTimer
		bestScore = 300 - int(currentTimer)
	return bestScore

func getScore():
	return 300 - int(currentTimer)

func clickedRightShape():
	currentLevel += 1
	if currentLevel > 5:
		get_tree().change_scene_to_file("res://Scenes/title.tscn")
	else:
		get_tree().change_scene_to_file("res://Scenes/someLevel.tscn")

func clickedWrongShape():
	lost = true
	get_tree().change_scene_to_file("res://Scenes/title.tscn")
