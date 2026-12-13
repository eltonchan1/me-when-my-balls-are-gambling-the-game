extends Node2D

const BALL = preload("res://ball.tscn")

var active_balls := 0

func _ready():
	EventBus.ball_landed.connect(_on_ball_landed)
	EventBus.split_requested.connect(_on_split_requested)

func spawn(pos: Vector2, velocity := Vector2.ZERO, used: Array = []):
	var ball = BALL.instantiate()
	ball.position = to_local(pos)
	ball.linear_velocity = velocity
	ball.used_splitters = used.duplicate()
	active_balls += 1
	add_child.call_deferred(ball)

func _on_ball_landed(ball, reward):
	if ball.is_queued_for_deletion():
		return
	ball.queue_free()
	active_balls -= 1
	EventBus.ball_retired.emit(reward)

func _on_split_requested(ball):
	if ball.is_queued_for_deletion():
		return
	var v = ball.linear_velocity
	var side = -v.x if abs(v.x) > 20 else randf_range(-100, 100)
	var offset = Vector2(signf(side) * 17, 0)
	spawn(ball.global_position + offset, Vector2(side, v.y), ball.used_splitters)
