extends RigidBody2D
class_name ShapeclickMove

@export var color:Color = Color.BLUE
@export var correctShapeclick:bool = false
@export var direction:Vector2 = Vector2.ZERO
var roundOngoing:bool = false
var setVelocity:bool = false

func _ready() -> void:
	var mat = PhysicsMaterial.new()
	mat.bounce = 1.0
	mat.friction = 0.0
	physics_material_override = mat
	var children = get_children()
	self.input_event.connect(_on_input_event)
	for child in children:
		if child is Sprite2D:
			child.modulate = color

func _process(_delta: float) -> void:
	if roundOngoing && !setVelocity:
		linear_velocity = direction.normalized() * 200
		setVelocity = true

func isLeftClick(event: InputEvent) -> bool:
	if event is InputEventMouseButton and event.pressed:
		if event.button_index == MOUSE_BUTTON_LEFT:
			return true
	return false

func _on_input_event(viewport: Node, event: InputEvent, shape_idx: int) -> void:
	if isLeftClick(event):
		if correctShapeclick:
			GameManager.clickedRightShape()
		else:
			GameManager.clickedWrongShape()
