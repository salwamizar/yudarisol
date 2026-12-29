extends Control

func _on_button_pressed():
	var gameInsert = get_parent().get_node("game_insert")
	if gameInsert.visible == false:
		gameInsert.visible = true
	elif gameInsert.visible == true:
		gameInsert.visible= false
# Called when the node enters the scene tree for the first time.

func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
