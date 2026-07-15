extends Control
class_name ShopManager

@onready var ball = $"../../Pong/Ball"

var game_stage := 0

var current_items_coin := 0

var used_item := ""

var ticket_spawning := false


func _process(delta: float) -> void:
	
	if ball.coins == 5 and game_stage == 0:
		new_coin_item("Ticket")
		game_stage += 1
		
		print("5 Coins reached", game_stage, current_items_coin, ball.coins)


	if used_item != "":
		match used_item:
			"Ticket":
				ticket_spawning = true
				spawn_ticket()


func new_coin_item(item_name: String):

	match current_items_coin:

		0:
			var slot = get_node("$Items_Coins/Coins_1")
			slot.set_item(item_name)

		1:
			var slot = get_node("$Items_Coins/Coins_2")
			slot.set_item(item_name)

		2:
			var slot = get_node("$Items_Coins/Coins_3/Button")
			slot.set_item(item_name)


	current_items_coin += 1



func use_item(item_name:String):

	used_item = item_name



func spawn_ticket():

	if ticket_spawning:
		print("Spawn ticket")
		# Ticket spawning code here
