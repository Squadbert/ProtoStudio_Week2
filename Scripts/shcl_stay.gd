extends Node2D
class_name ShapeclickStay

@export var color:Color = Color.BLUE
var area:Area2D = null
@export var correctShapeclick:bool = false
var roundOngoing:bool = false

func _ready() -> void:
	var children = get_children()
	for child in children:
		if child is Sprite2D:
			child.modulate = color
		elif child is Area2D:
			area = child
			area.input_event.connect(_on_area_2d_input_event)
	if area == null:
		print("Area not set.")

func isLeftClick(event: InputEvent) -> bool:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			return true
	return false

func _on_area_2d_input_event(_viewport: Node, event: InputEvent, _shape_idx: int) -> void:
	if isLeftClick(event):
		if correctShapeclick:
			GameManager.clickedRightShape()
		else:
			GameManager.clickedWrongShape()
