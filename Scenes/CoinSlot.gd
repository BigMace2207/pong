extends Button
class_name CoinSlot
## A single shop slot that displays a collected item and lets the player
## click it to use that item. ShopManager owns the list of slots and decides
## which slot gets filled next; this script only manages one slot's own state.

var item_name := ""

## The Panel wrapping this button; hidden while the slot is empty.
@onready var slot_panel: Control = get_parent() as Control


func _ready() -> void:
	slot_panel.visible = false
	add_to_group("coin_slots")


func set_item(new_item_name: String) -> void:
	item_name = new_item_name
	slot_panel.visible = true


func clear_slot() -> void:
	item_name = ""
	slot_panel.visible = false


func _pressed() -> void:
	if item_name.is_empty():
		return

	# Looked up here rather than cached in @onready: ShopManager only joins
	# the "shop_manager" group during its own _ready(), which Godot calls
	# after this node's _ready() since this node is deeper in the tree.
	var shop_manager := get_tree().get_first_node_in_group("shop_manager") as ShopManager
	if shop_manager:
		shop_manager.use_item(self, item_name)

	clear_slot()
