extends CharacterBody2D
## Vertical paddle control for the human player. The paddle's x-position is
## locked to wherever it started, and its y-position is clamped to the
## playfield so it can't be pushed past the walls.

@export var speed := 500.0

const VERTICAL_BOUNDS := 250.0

var locked_x: float


func _ready() -> void:
	locked_x = global_position.x


func _physics_process(_delta: float) -> void:
	var input := Input.get_axis("move_up", "move_down")

	velocity = Vector2(0, input * speed)
	move_and_slide()

	global_position.x = locked_x
	global_position.y = clamp(global_position.y, -VERTICAL_BOUNDS, VERTICAL_BOUNDS)
