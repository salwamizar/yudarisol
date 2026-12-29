extends Area2D

@export var item_scene: PackedScene

func spawn():
	if Item.occupied:
		return
	for body in get_overlapping_bodies():
		if body is Item:
			return
	var item = item_scene.instantiate() 
	get_parent().add_child(item)
	item.global_position = get_global_mouse_position()
	item.grab()

func _on_input_event(viewport, event, shape_idx):
	if event is InputEventMouseButton and event.button_index == MOUSE_BUTTON_LEFT:
		if event.pressed:
			spawn()
