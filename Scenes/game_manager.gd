extends Node2D

@onready var ball = $"../Pong/Ball"
@onready var counter = $"../UI/Coins/Counter"
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	counter.text = str(ball.coins)
