extends Area2D

var insidefoods = {}

func _ready() -> void:
	print("bag is here")

func _process(delta: float) -> void:
	pass

func _on_body_entered(body):
	if body is RigidBody2D:
		insidefoods[body.food_name] = insidefoods.get(body.food_name, 0) + 1
		print(insidefoods)

func _on_body_exited(body):
	if body is RigidBody2D:
		insidefoods[body.food_name] = insidefoods.get(body.food_name, 0) - 1
		if insidefoods[body.food_name] == 0:
			insidefoods.erase(body.food_name)
		print(insidefoods)
