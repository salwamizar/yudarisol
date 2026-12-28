extends RigidBody2D
class_name Item
var held = false
var offset = Vector2.ZERO
static var occupied = false  

@export var speed = 1000.0
@export var food_name = "crystal" 

func grab():
	if occupied:
		return
	held = true
	offset = global_position - get_global_mouse_position()
	lock_rotation = true
	occupied = true

func release():
	if not held:
		return
	held = false
	lock_rotation = false
	occupied = false
	linear_velocity = linear_velocity * 0.20

func _physics_process(delta):
	if held:
		var target = get_global_mouse_position() + offset
		linear_velocity = (target - global_position) / delta
		linear_velocity = linear_velocity.limit_length(7000)

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			grab()

func _input(event):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed and held:
			release()
			get_viewport().set_input_as_handled()
