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
var chosenObjectMoves:bool = false

func _ready() -> void:
	typesOfShapeclick = [move_circle,move_square,move_star,move_triangle,stay_circle,stay_square,stay_star,stay_triangle]
	#Decide on shapeclick
	var correct_type = rng.randi_range(0,3)
	var correct_positon = Vector2(rng.randf_range(0,1150),rng.randf_range(0,650))
	spawnShapeclick(correct_type,Color.RED, correct_positon, true)
	if correct_type >= 0 && correct_type <= 3:
		print("Moving!")
		chosenObjectMoves = true
	for node in get_node("Find").get_children():
		spawnShapeclick(correct_type,Color.RED, node.global_position, true)

func spawnShapeclick(type:int, color:Color, position:Vector2, correct:bool = false):
	var shapeclick = typesOfShapeclick[type].instantiate()
	if chosenObjectMoves:
		shapeclick.move = false
		shapeclick.freeze = true
	else:
		if type >= 0 && type <= 3 && !chosenObjectMoves:
			shapeclick.direction = Vector2(rng.randi(), rng.randi())
	shapeclick.correctShapeclick = correct
	shapeclick.color = color
	shapeclick.global_position = position
	add_child(shapeclick)
	listOfShapeclick.append(shapeclick)

func _process(delta: float) -> void:
	GameManager.addToTimer(delta)
