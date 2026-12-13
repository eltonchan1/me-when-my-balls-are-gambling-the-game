extends Area2D

@export var reward := 1
@export var colour := 1

func _ready():
	if colour == 1:
		$Sprite2D.visible = true
	elif colour == 2:
		$Sprite2D2.visible = true
	elif colour == 3:
		$Sprite2D3.visible = true
	else:
		$Sprite2D4.visible = true
	$Label.text = "+" + str(reward)
	body_entered.connect(_on_body_entered)

func _on_body_entered(body):
	if body.is_in_group("balls"):
		EventBus.ball_landed.emit(body, reward)
