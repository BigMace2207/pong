extends Node2D

@onready var ball = $"../Pong/Ball"
var game_stage = 0
var currentItems_Coin = 0
var slotOneItem_Coin = ""
var slotTwoItem_Coin = ""
var slotThreeItem_Coin = ""

var used_item = ""

var ticket_spawning = false

func _process(delta: float) -> void:
	if (ball.coins == 5) && (game_stage == 0):
		newCoinItem("Ticket")
		game_stage += 1
		print ("5 COins reached", game_stage, currentItems_Coin, ball.coins)
	if used_item != "":
		
		match used_item:
			"Ticket":
				ticket_spawning = true

func newCoinItem(itemName):
	match currentItems_Coin:
		0:
			$"../UI/Shop/Disable Buttons_Coins/Coins_1".visible = false
			$"../UI/Shop/Items_Coins/Coins_1".visible = true
			slotOneItem_Coin = itemName
		1:
			$"../UI/Shop/Disable Buttons_Coins/Coins_2".visible = false
			$"../UI/Shop/Items_Coins/Coins_2".visible = true
			slotTwoItem_Coin = itemName
		3:
			$"../UI/Shop/Disable Buttons_Coins/Coins_3".visible = false
			$"../UI/Shop/Items_Coins/Coins_3".visible = true
			slotThreeItem_Coin = itemName

func spawn_ticket(ticket_spawning):
	if ticket_spawning == true:
		pass
				
func _on_button_pressed_coin1() -> void:
	used_item = slotOneItem_Coin
	$"../UI/Shop/Disable Buttons_Coins/Coins_1".visible = true
	$"../UI/Shop/Items_Coins/Coins_1".visible = false
func _on_button_pressed_coin2() -> void:
	used_item = slotTwoItem_Coin
	$"../UI/Shop/Disable Buttons_Coins/Coins_2".visible = true
	$"../UI/Shop/Items_Coins/Coins_2".visible = false
func _on_button_pressed_coin3() -> void:
	used_item = slotThreeItem_Coin
	$"../UI/Shop/Disable Buttons_Coins/Coins_3".visible = true
	$"../UI/Shop/Items_Coins/Coins_3".visible = false
