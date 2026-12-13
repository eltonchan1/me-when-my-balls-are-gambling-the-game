extends RigidBody2D

var used_splitters: Array = []
var still_time := 0.0

func _ready():
	body_entered.connect(_on_body_entered)

func _physics_process(delta):
	if linear_velocity.length() < 5.0:
		still_time += delta
	else:
		still_time = 0.0
	if still_time > 3.0:
		EventBus.ball_landed.emit(self, 0)

func _on_body_entered(body):
	if not body.is_in_group("pegs"):
		return
	if body.is_splitter and not body in used_splitters:
		used_splitters.append(body)
		EventBus.split_requested.emit(self)
		$AudioStreamPlayer.pitch_scale = randf_range(0.9, 1.1)
		$AudioStreamPlayer.play()
	else:
		on_normal_hit(body)

func on_normal_hit(peg):
	$AudioStreamPlayer2.pitch_scale = randf_range(0.9, 1.1)
	$AudioStreamPlayer2.play()
