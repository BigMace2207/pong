extends CharacterBody2D
## Simple reactive AI paddle: tracks the ball's y-position whenever the ball
## is travelling toward this paddle, and holds still otherwise.

@export var speed := 450.0

const VERTICAL_BOUNDS := 250.0
const REACTION_DEADZONE := 15.0

@onready var ball: Ball = get_tree().get_first_node_in_group("ball") as Ball

var locked_x: float


func _ready() -> void:
	locked_x = global_position.x


func _physics_process(_delta: float) -> void:
	if ball == null:
		return

	# Only move if the ball is travelling toward this paddle.
	if ball.velocity.x < 0:
		var target_y := ball.global_position.y
		var difference := target_y - global_position.y

		if abs(difference) > REACTION_DEADZONE:
			velocity.y = sign(difference) * speed
		else:
			velocity.y = 0
	else:
		velocity.y = 0

	move_and_slide()
	global_position.x = locked_x
	global_position.y = clamp(global_position.y, -VERTICAL_BOUNDS, VERTICAL_BOUNDS)
