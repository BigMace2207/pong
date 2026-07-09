extends Control

@onready var game_container: SubViewportContainer = $GameContainer
@onready var game_viewport: SubViewport = $GameContainer/GameViewport

const INTERNAL_SIZE := Vector2i(1920, 1080)

func _ready() -> void:
	game_viewport.size = INTERNAL_SIZE
	game_viewport.transparent_bg = false
	game_viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	_center_game()

func _notification(what: int) -> void:
	if what == NOTIFICATION_RESIZED:
		_center_game()

func _center_game() -> void:
	var window_size := get_viewport_rect().size
	var scale := min(window_size.x / float(INTERNAL_SIZE.x), window_size.y / float(INTERNAL_SIZE.y))
	var final_size := Vector2(INTERNAL_SIZE) * scale
	game_container.size = final_size
	game_container.position = (window_size - final_size) * 0.5
