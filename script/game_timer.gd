extends Node
@onready var timer: Timer = $Timer
@onready var label: Label = $CanvasLayer/Label
@onready var start_button: Button = $CanvasLayer/startButton
@onready var pause_button: Button = $CanvasLayer/pauseButton


@export var timerLeft = 5

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer.wait_time = timerLeft
	timer.start()
	get_tree().paused = false
	start_button.hide()
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	label.text = str(ceil(timer.time_left))


func _on_timer_timeout() -> void:
	get_tree().change_scene_to_file("res://scenes/main_menu.tscn")
	queue_free()


func _on_pause_button_pressed() -> void:
	pause_button.hide()
	start_button.show()
	timer.paused = true
	get_tree().paused = true
	


func _on_start_button_pressed() -> void:
	timer.paused = false
	if timer.is_stopped():
		timer.start()
	get_tree().paused = false
	start_button.hide()
	pause_button.show() 
	
