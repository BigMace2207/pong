extends CharacterBody2D

@export var speed := 450.0

@onready var ball = get_tree().get_first_node_in_group("ball")

var locked_x: float

func _ready():
	locked_x = global_position.x
	
func _physics_process(delta):
	if ball == null:
		return

	# Only move if the ball is travelling left
	if ball.velocity.x < 0:
		var target_y = ball.global_position.y
		var difference = target_y - global_position.y

		if abs(difference) > 15:
			velocity.y = sign(difference) * speed
		else:
			velocity.y = 0
	else:
		velocity.y = 0

	move_and_slide()
	global_position.x = locked_x
	global_position.y = clamp(global_position.y, -250, 250)
