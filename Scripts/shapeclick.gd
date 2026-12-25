extends Control
@export_enum("Square", "Circle", "Triangle", "Star") var shape:String = "Square"
var shapes = {
	"Star": preload("res://Assets/star.png"),
}
@export var color:Color = Color.BLUE
@export var correctShapeclick:bool = false

func _ready() -> void:
	$Shape.texture = shapes.get(shape)
	$Shape.modulate = color

func isLeftClick(event: InputEvent) -> bool:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			return true
	return false

func _on_gui_input(event: InputEvent) -> void:
	if isLeftClick(event):
		print("Hi")
