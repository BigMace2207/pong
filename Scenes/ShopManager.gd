extends Control
class_name ShopManager
## Coordinates the coin-item shop: hands newly-collected items to the next
## open coin slot, and reacts when the player clicks a slot to use an item.
##
## Coin slots are configured as arrays below so that adding another slot is
## just a matter of adding another Panel/Button pair in the scene and another
## entry to these two arrays - no other code needs to change.

const COINS_PER_TICKET := 5

## The clickable slots, in the order they should be filled.
@onready var coin_slots: Array[CoinSlot] = [
	$Items_Coins/Coins_1/Button,
	$Items_Coins/Coins_2/Button,
	$Items_Coins/Coins_3/Button,
]

## Locked/disabled placeholders shown behind each coin slot until it holds an item.
@onready var coin_slot_disabled_overlays: Array[CanvasItem] = [
	$"Disable Buttons_Coins/Coins_1",
	$"Disable Buttons_Coins/Coins_2",
	$"Disable Buttons_Coins/Coins_3",
]

@onready var ball: Ball = $"../../Pong/Ball"

var game_stage := 0
var current_items_coin := 0
var used_item := ""
var ticket_spawning := false


func _ready() -> void:
	add_to_group("shop_manager")


func _process(_delta: float) -> void:
	if ball.coins >= COINS_PER_TICKET and game_stage == 0:
		new_coin_item("Ticket")
		game_stage += 1

	if not used_item.is_empty():
		match used_item:
			"Ticket":
				ticket_spawning = true
				spawn_ticket()


## Fills the next open coin slot with the given item, if any slot is free.
func new_coin_item(item_name: String) -> void:
	if current_items_coin >= coin_slots.size():
		return  # All coin slots are already full.

	coin_slots[current_items_coin].set_item(item_name)
	coin_slot_disabled_overlays[current_items_coin].visible = false
	current_items_coin += 1


## Called by a CoinSlot when the player clicks it to use its item.
func use_item(slot: CoinSlot, item_name: String) -> void:
	used_item = item_name

	var slot_index := coin_slots.find(slot)
	if slot_index != -1:
		coin_slot_disabled_overlays[slot_index].visible = true


func spawn_ticket() -> void:
	if not ticket_spawning:
		return

	# TODO: Implement ticket spawning once the ticket item is designed.
	pass
