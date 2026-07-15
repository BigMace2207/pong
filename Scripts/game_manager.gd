extends Node2D
## Keeps the on-screen coin counter in sync with the ball's collected coins.

@onready var ball: Ball = $"../Pong/Ball"
@onready var counter: RichTextLabel = $"../UI/Coins/Counter"


func _process(_delta: float) -> void:
	counter.text = str(ball.coins)
