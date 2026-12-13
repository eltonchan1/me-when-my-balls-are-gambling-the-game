extends StaticBody2D

@export var is_splitter := false

func _ready():
	$Sprite2D.visible = true
	$Sprite2D2.visible = false
	if is_splitter:
		make_splitter()

func make_splitter():
	is_splitter = true
	$Sprite2D2.visible = true
