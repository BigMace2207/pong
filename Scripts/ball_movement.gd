extends CharacterBody2D

@export var speed := 400.0
@export var coins := 0

var coin_cooldown := 0.0

var paddle_bounce = preload("res://Audio/sfx/random.wav")
var wall_bounce = preload("res://Audio/sfx/blipSelect.wav")
@onready var audio_player = $"../../Audio"

func _ready():
	velocity = Vector2.RIGHT.rotated(randf_range(-0.4, 0.4)) * speed


func _physics_process(delta):
	coin_cooldown -= delta

	var collision = move_and_collide(velocity * delta)

	if collision:
		var collider = collision.get_collider()

		if collider.is_in_group("paddles"):
			var offset = (global_position.y - collider.global_position.y) / 50.0
			offset = clamp(offset, -1.0, 1.0)

			# Add coin when hitting player paddle
			if collider.is_in_group("player") and coin_cooldown <= 0:
				audio_player.stream = paddle_bounce
				audio_player.play()
				coins += 1
				coin_cooldown = 1.0
				speed += 5
				

			# Bounce off paddle
			velocity = Vector2(-sign(velocity.x), offset).normalized() * speed

			# Push ball away from paddle to prevent sticking
			global_position += collision.get_normal() * 2

			# Prevent perfectly horizontal movement
			if abs(velocity.y) < 100:
				velocity.y = 100 * sign(randf_range(-1, 1))
				velocity = velocity.normalized() * speed

		else:
			# Bounce off walls
			velocity = velocity.bounce(collision.get_normal())
			velocity = velocity.normalized() * speed
			if collider.is_in_group("enemy"):
				audio_player.stream = paddle_bounce
				audio_player.play()
			else:
				audio_player.stream = wall_bounce
				audio_player.play()



func _on_goal_right_body_entered(body: Node2D) -> void:
	visible = false
	
func _on_goal_left_body_entered(body: Node2D) -> void:
	visible = false
