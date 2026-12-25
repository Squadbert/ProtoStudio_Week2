extends Node2D

@export var color:Color = Color.BLUE
@export var correctShapeclick:bool = false
@export var move:bool = false
var roundOngoing:bool = false

func _ready() -> void:
	$Shape.modulate = color

func _process(delta: float) -> void:
	if move && roundOngoing:
		print("Moving!")

func isLeftClick(event: InputEvent) -> bool:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			return true
	return false

func _on_area_2d_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if isLeftClick(event):
		if correctShapeclick:
			GameManager.clickedRightShape()
		else:
			GameManager.clickedWrongShape()
