extends Node
var move_circle := load("res://Scenes/objects/shcl_circle_move.tscn")
var move_square := load("res://Scenes/objects/shcl_square_move.tscn")
var move_star := load("res://Scenes/objects/shcl_star_move.tscn")
var move_triangle := load("res://Scenes/objects/shcl_triangle_move.tscn")
var stay_circle := load("res://Scenes/objects/shcl_circle_stay.tscn")
var stay_square := load("res://Scenes/objects/shcl_square_stay.tscn")
var stay_star := load("res://Scenes/objects/shcl_star_stay.tscn")
var stay_triangle := load("res://Scenes/objects/shcl_triangle_stay.tscn")
var typesOfShapeclick:Array
var listOfShapeclick:Array[Node2D] = []
enum shapeclicks{
	MOVE_CIRCLE = 0,
	MOVE_SQUARE = 1,
	MOVE_STAR = 2,
	MOVE_TRIANGLE = 3,
	STAY_CIRCLE = 4,
	STAY_SQUARE = 5,
	STAY_STAR = 6,
	STAY_TRIANGLE = 7
}
var rng = RandomNumberGenerator.new()
var randomShape:bool = false
var shapeToBe:int = -1
var lowerRandShape:int = -1
var upperRandShape:int = -1
var randomColors:bool = false
var colorToBe:Color = Color.from_rgba8(255,255,255)

func _ready() -> void:
	typesOfShapeclick = [move_circle,move_square,move_star,move_triangle,stay_circle,stay_square,stay_star,stay_triangle]
	#Diff color, same shape 0-2
	#Same color, diff shape 3-5
	#Diff everything        6
	var typeOfDiscern:int = rng.randi_range(0,6)
	#Do all move      0-1
	#Do all stay      2-3
	#Do half and half 4
	var typeOfMovement:int = rng.randi_range(0,4)
	#----------
	var correct_type:int
	if typeOfMovement == 0 || typeOfMovement == 1:
		lowerRandShape = 4
		upperRandShape = 7
	elif typeOfMovement == 2 || typeOfMovement == 3:
		lowerRandShape = 0
		upperRandShape = 3
	elif typeOfMovement == 4:
		lowerRandShape = 0
		upperRandShape = 7
	correct_type = rng.randi_range(lowerRandShape, upperRandShape)
	var leadColor:int = rng.randi_range(1,3)
	if leadColor == 1:
		colorToBe = Color.from_rgba8(255,0,0)
	elif leadColor == 2:
		colorToBe = Color.from_rgba8(0,255,0)
	elif leadColor == 3:
		colorToBe = Color.from_rgba8(0,0,255)
	
	if typeOfDiscern >= 0 && typeOfDiscern <= 2:
		randomColors = true
		shapeToBe = correct_type
	elif typeOfDiscern >= 3 && typeOfDiscern <= 5:
		randomShape = true
	elif typeOfDiscern == 6:
		randomColors = true
		randomShape = true
	
	var correct_position = Vector2(rng.randf_range(250,1150),rng.randf_range(0,650))
	spawnShapeclick(correct_type, colorToBe, correct_position, true)
	
	for node in get_node("Find").get_children():
		spawnShapeclick(correct_type, colorToBe, node.global_position, true, true)
	#----------
	var wrongShapeclickColor:Color
	var wrongShapeclickType:int
	var wrongShapeclickPosition:Vector2
	for i in range(50):
		if randomColors:
			wrongShapeclickColor = Color.from_rgba8(colorToBe.r8 + rng.randi_range(100,200),
								colorToBe.g8 + rng.randi_range(100,200), 
								colorToBe.b8 + rng.randi_range(100,200))
		else:
			wrongShapeclickColor = colorToBe
		if randomShape:
			wrongShapeclickType = rng.randi_range(lowerRandShape, upperRandShape)
			if lowerRandShape == 0 && upperRandShape == 7:
				var oppositeNum:int
				if correct_type >= 4:
					oppositeNum = correct_type - 4
				else:
					oppositeNum = correct_type + 4
				while wrongShapeclickType == correct_type || wrongShapeclickType == oppositeNum:
					wrongShapeclickType = rng.randi_range(lowerRandShape, upperRandShape)
			else:
				while wrongShapeclickType == correct_type:
					wrongShapeclickType = rng.randi_range(lowerRandShape, upperRandShape)
		else:
			wrongShapeclickType = correct_type
		wrongShapeclickPosition = Vector2(rng.randf_range(250,1150),rng.randf_range(0,650))
		while correct_position.distance_to(wrongShapeclickPosition) <= 50.0:
			wrongShapeclickPosition = Vector2(rng.randf_range(250,1150),rng.randf_range(0,650))
		spawnShapeclick(wrongShapeclickType, wrongShapeclickColor, wrongShapeclickPosition, false)

func spawnShapeclick(type:int, color:Color, position:Vector2, correct:bool = false, dontMove:bool = false):
	var shapeclick = typesOfShapeclick[type].instantiate()
	if type >= 0 && type <= 3 && dontMove:
		shapeclick.move = false
		shapeclick.freeze = true
	elif type >= 0 && type <= 3:
		shapeclick.direction = Vector2(rng.randi(), rng.randi())
	shapeclick.correctShapeclick = correct
	shapeclick.color = color
	shapeclick.global_position = position
	add_child(shapeclick)
	listOfShapeclick.append(shapeclick)

func _process(delta: float) -> void:
	GameManager.addToTimer(delta)
