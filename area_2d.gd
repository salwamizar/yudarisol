extends Area2D

func _ready() -> void:
	print("bag is here")


func _process(delta: float) -> void:
	pass

func _on_body_entered(body):
	print("something entered: ", body.name)
