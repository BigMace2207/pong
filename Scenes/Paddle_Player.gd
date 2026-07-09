extends CharacterBody2D

@export var speed := 500.0

var locked_x: float

func _ready():
	locked_x = global_position.x

func _physics_process(delta):
	var input := Input.get_axis("move_up", "move_down")

	velocity = Vector2(0, input * speed)
	move_and_slide()

	global_position.x = locked_x
	global_position.y = clamp(global_position.y, -250, 250)
