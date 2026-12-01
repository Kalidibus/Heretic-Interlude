extends ScrollContainer

@onready var scrollbar: VScrollBar = get_v_scroll_bar()

var follow_log := true

func _ready() -> void:
	scrollbar.value_changed.connect(_on_scrollbar_value_changed)
	scrollbar.changed.connect(_on_scrollbar_changed)

func _on_scrollbar_value_changed(_value: float) -> void:
	# Scrolling to the bottom resumes following new entries.
	follow_log = scroll_vertical >= scrollbar.max_value - scrollbar.page - 2

func _on_scrollbar_changed() -> void:
	if follow_log:
		call_deferred("_scroll_to_bottom")

func _scroll_to_bottom() -> void:
	scroll_vertical = scrollbar.max_value - scrollbar.page
