extends Control
class_name ShopManager
## Coordinates the coin-item and ticket-item shops: hands newly-collected
## items to the next open slot on each side, and reacts when the player
## clicks a slot to use an item.
##
## Slots are configured as arrays below so that adding another one is just a
## matter of adding another Panel/Button pair in the scene and another entry
## to the relevant arrays - no other code needs to change.

const COINS_PER_TICKET := 5
const TICKETS_PER_ITEM := 5

## The clickable coin-side slots, in the order they should be filled.
@onready var coin_slots: Array[CoinSlot] = [
	$Items_Coins/Coins_1/Button,
	$Items_Coins/Coins_2/Button,
	$Items_Coins/Coins_3/Button,
]

## Locked/disabled placeholders shown behind each coin slot until it holds an item.
@onready var coin_slot_disabled_overlays: Array[CanvasItem] = [
	$Disabled_Coins/Coins_1,
	$Disabled_Coins/Coins_2,
	$Disabled_Coins/Coins_3,
]

## The clickable ticket-side slots, in the order they should be filled.
@onready var ticket_slots: Array[CoinSlot] = [
	$Items_Ticket/Ticket_1/Button,
	$Items_Ticket/Ticket_2/Button,
	$Items_Ticket/Ticket_3/Button,
]

## Locked/disabled placeholders shown behind each ticket slot until it holds an item.
@onready var ticket_slot_disabled_overlays: Array[CanvasItem] = [
	$Disabled_Ticket/Ticket_1,
	$Disabled_Ticket/Ticket_2,
	$Disabled_Ticket/Ticket_3,
]

@onready var ball: Ball = $"../../Pong/Ball"
@onready var ticket_pickup: TicketPickup = $"../../Pong/TicketPickup"

var game_stage := 0
var current_items_coin := 0
var ticket_stage := 0
var current_items_ticket := 0
var used_item := ""
var ticket_spawning := false


func _ready() -> void:
	add_to_group("shop_manager")


func _process(_delta: float) -> void:
	if ball.coins >= COINS_PER_TICKET and game_stage == 0:
		new_coin_item("Ticket")
		game_stage += 1

	if ball.tickets >= TICKETS_PER_ITEM and ticket_stage == 0:
		new_ticket_item("Ticket")
		ticket_stage += 1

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


## Fills the next open ticket slot with the given item, if any slot is free.
func new_ticket_item(item_name: String) -> void:
	if current_items_ticket >= ticket_slots.size():
		return  # All ticket slots are already full.

	ticket_slots[current_items_ticket].set_item(item_name)
	ticket_slot_disabled_overlays[current_items_ticket].visible = false
	current_items_ticket += 1


## Called by a CoinSlot when the player clicks it to use its item.
func use_item(slot: CoinSlot, item_name: String) -> void:
	used_item = item_name

	var coin_index := coin_slots.find(slot)
	if coin_index != -1:
		coin_slot_disabled_overlays[coin_index].visible = true
		return

	var ticket_index := ticket_slots.find(slot)
	if ticket_index != -1:
		ticket_slot_disabled_overlays[ticket_index].visible = true


## Reveals the on-field ticket pickup the first time the "Ticket" item is used.
func spawn_ticket() -> void:
	if not ticket_spawning:
		return

	ticket_pickup.activate()
