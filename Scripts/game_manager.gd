extends Node2D
## Keeps the on-screen coin and ticket counters in sync with the ball's totals.

@onready var ball: Ball = $"../Pong/Ball"
@onready var counter: RichTextLabel = $"../UI/Coins/Counter"
@onready var counter_tokens: RichTextLabel = $"../UI/Tokens/Counter_Tokens"


func _process(_delta: float) -> void:
	counter.text = str(ball.coins)
	counter_tokens.text = str(ball.tickets)
