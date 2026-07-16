extends Area2D
class_name TicketPickup
## A collectible that grants the player a ticket when the ball touches it.
## Hidden until the shop's "Ticket" item is used. Relocates to a new random
## spot whenever it's collected, and whenever ShopManager tells it the ball
## has bounced off the enemy paddle.

const PLAYFIELD_HALF_WIDTH := 450.0
const PLAYFIELD_HALF_HEIGHT := 280.0


func _ready() -> void:
	visible = false
	monitoring = false
	body_entered.connect(_on_body_entered)


func activate() -> void:
	if visible:
		return

	randomize_position()
	visible = true
	monitoring = true


func randomize_position() -> void:
	position = Vector2(
		randf_range(-PLAYFIELD_HALF_WIDTH, PLAYFIELD_HALF_WIDTH),
		randf_range(-PLAYFIELD_HALF_HEIGHT, PLAYFIELD_HALF_HEIGHT),
	)


func _on_body_entered(body: Node2D) -> void:
	if body is Ball:
		body.tickets += 1
		randomize_position()
