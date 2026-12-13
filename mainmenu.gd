extends Node2D

func _ready() -> void:
	$Button.pressed.connect(_on_play)
	$Button2.pressed.connect(_on_quit)
	$AudioStreamPlayer.play()

func _on_play() -> void:
	get_tree().change_scene_to_file("res://main.tscn")

func _on_quit() -> void:
	get_tree().quit()
