extends Node

@export var launch_speed := 400.0

@onready var drop_point: Marker2D = $"../board/drop"
@onready var game_manager = $"../gamemanager"
@onready var drop_timer: Timer = $droptimer

func _ready():
	drop_timer.wait_time = 0.05
	drop_timer.timeout.connect(_on_drop_timer)

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("drop"):
		drop()
		drop_timer.start()

func _on_drop_timer():
	if Input.is_action_pressed("drop"):
		drop()
	else:
		drop_timer.stop()

func drop():
	var start := drop_point.global_position
	var direction := start.direction_to(drop_point.get_global_mouse_position())
	var spread := deg_to_rad(15.0)
	direction = direction.rotated(randf_range(-spread, spread))
	game_manager.try_drop(start, direction * launch_speed)
