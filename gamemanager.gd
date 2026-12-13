extends Node

const PRICE_STEP := 5

var balls := 10
var time_up := false
var game_over := false
var splitter_price := 10

@onready var game_timer: Timer = $"../board/gametimer"

func _ready():
	EventBus.ball_retired.connect(_on_ball_retired)
	game_timer.timeout.connect(_on_time_up)
	%buysplitterbutton.pressed.connect(buy_splitter)
	%restartbutton.pressed.connect(func(): get_tree().reload_current_scene())
	%toplabel.visible = false
	$"../hud/gameover/Sprite2D".visible = false
	$"../hud/gameover/Sprite2D2".visible = false
	update_price_label()
	%gameover.hide()
	update_hud()
	$"../AudioStreamPlayer".play()

func _process(_delta):
	%timelabel.text = "time: %d" % ceili(game_timer.time_left)
	$"../hud/Label".text = str(get_tree().get_nodes_in_group("balls").size())

func update_hud():
	%ballslabel.text = "balls: %d" % balls

const SHOOT_SPEED := 350.0

func try_drop(pos: Vector2, velocity: Vector2):
	if game_over or time_up or balls <= 0:
		return
	balls -= 1
	update_hud()
	%ballpool.spawn(pos, velocity)

func buy_splitter():
	if game_over or time_up or balls <= splitter_price:
		return
	var options = get_tree().get_nodes_in_group("pegs").filter(func(p): return not p.is_splitter)
	if options.is_empty():
		return
	balls -= splitter_price
	options.pick_random().make_splitter()
	splitter_price += PRICE_STEP
	update_hud()
	update_price_label()

func update_price_label():
	%buysplitterbutton.text = "buy (%d balls)" % splitter_price

func _on_ball_retired(reward):
	balls += reward
	$"../AudioStreamPlayer2".play()
	update_hud()
	check_end()

func _on_time_up():
	time_up = true
	check_end()

func check_end():
	if game_over or %ballpool.active_balls > 0:
		return
	if balls <= 0:
		end_game("you had 0 balls")
		%toplabel.text = "you went broke :("
		$"../hud/gameover/Sprite2D".visible = true
	elif time_up:
		end_game("you had %d balls" % balls)
		%toplabel.text = "you were too good so you got banned"
		$"../hud/gameover/Sprite2D2".visible = true

func end_game(message: String):
	game_over = true
	game_timer.stop()
	%toplabel.show()
	%resultlabel.text = message
	%gameover.show()
