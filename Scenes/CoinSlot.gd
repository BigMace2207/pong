extends Button
class_name CoinSlot

var item_name := ""

@onready var shop_manager = get_tree().get_first_node_in_group("shop_manager")


func _ready() -> void:
	# Hide empty slots at the start
	visible = false
	
	# Add this button to the coin slot group
	add_to_group("coin_slots")


func set_item(new_item: String) -> void:
	item_name = new_item
	
	# Show the button once it has an item
	visible = true
	
	print("Slot filled with:", item_name)


func _pressed() -> void:
	if item_name == "":
		return
	
	print("Using item:", item_name)
	
	# Tell the shop manager which item was used
	if shop_manager:
		shop_manager.use_item(item_name)
	
	clear_slot()


func clear_slot() -> void:
	item_name = ""
	visible = false
