extends CharacterBody2D
class_name Ball
## Ball physics: bounces between paddles and walls, tracks the player's
## collected coins, and hides itself when a goal is scored.

@export var speed := 400.0
@export var coins := 0
@export var tickets := 0

const INITIAL_LAUNCH_ANGLE_RANGE := 0.4
const COIN_COOLDOWN_DURATION := 1.0
const SPEED_GAIN_PER_COIN := 5.0
const MIN_VERTICAL_SPEED := 100.0
const PADDLE_PUSHBACK_DISTANCE := 2.0
const PADDLE_BOUNCE_OFFSET_SCALE := 50.0

var coin_cooldown := 0.0

var paddle_bounce := preload("res://Audio/sfx/random.wav")
var wall_bounce := preload("res://Audio/sfx/blipSelect.wav")
@onready var audio_player: AudioStreamPlayer = $"../../Audio"
@onready var ticket_pickup: TicketPickup = $"../TicketPickup"


func _ready() -> void:
	var launch_angle := randf_range(-INITIAL_LAUNCH_ANGLE_RANGE, INITIAL_LAUNCH_ANGLE_RANGE)
	velocity = Vector2.RIGHT.rotated(launch_angle) * speed


func _physics_process(delta: float) -> void:
	coin_cooldown -= delta

	var collision := move_and_collide(velocity * delta)

	if collision:
		var collider := collision.get_collider() as Node2D

		if collider.is_in_group("paddles"):
			var offset := (global_position.y - collider.global_position.y) / PADDLE_BOUNCE_OFFSET_SCALE
			offset = clamp(offset, -1.0, 1.0)

			# Only the player's paddle awards coins, on a cooldown so a
			# single graze can't score multiple times.
			if collider.is_in_group("player") and coin_cooldown <= 0:
				audio_player.stream = paddle_bounce
				audio_player.play()
				coins += 1
				coin_cooldown = COIN_COOLDOWN_DURATION
				speed += SPEED_GAIN_PER_COIN

			# Bounce off the paddle.
			velocity = Vector2(-sign(velocity.x), offset).normalized() * speed

			# Push the ball away from the paddle to prevent sticking.
			global_position += collision.get_normal() * PADDLE_PUSHBACK_DISTANCE

			# Keep the bounce from becoming perfectly horizontal.
			if abs(velocity.y) < MIN_VERTICAL_SPEED:
				velocity.y = MIN_VERTICAL_SPEED * sign(randf_range(-1, 1))
				velocity = velocity.normalized() * speed
		else:
			# Bounce off walls (and the enemy paddle's hitbox, if hit from behind).
			velocity = velocity.bounce(collision.get_normal())
			velocity = velocity.normalized() * speed
			if collider.is_in_group("enemy"):
				audio_player.stream = paddle_bounce
				audio_player.play()
				ticket_pickup.randomize_position()
			else:
				audio_player.stream = wall_bounce
				audio_player.play()


func _on_goal_right_body_entered(_body: Node2D) -> void:
	visible = false


func _on_goal_left_body_entered(_body: Node2D) -> void:
	visible = false
