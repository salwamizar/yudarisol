extends Node
@onready var timer: Timer = $Timer
@onready var label: Label = $CanvasLayer/Label

@export var timerLeft = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = timerLeft
	timer.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	label.text = str(ceil(timer.time_left))


func _on_timer_timeout() -> void:
	get_tree().paused = true
	queue_free()
