extends Control

# -----------------------------------------------------------------------------
# OVERVIEW
# -----------------------------------------------------------------------------

# The audio manager can:
#
# 1. Play music and multiple sound effects concurrently from /audio/
# 2. Configure audio adjustment before and while playing
# 3. Fade in/out the sound
# 4. Indicate the time remaining
# 5. Loop and pause/start a playing sound

# -----------------------------------------------------------------------------
# CONSTANTS
# -----------------------------------------------------------------------------

const AUDIO_PATH: String = "audio"
const AUDIO_EXTENSIONS: PackedStringArray = ["mp3", "wav", "ogg"]

# -----------------------------------------------------------------------------
# VARIABLES
# -----------------------------------------------------------------------------

@export var tree: Tree
@export var track_container: VBoxContainer

@export var default_volume: SpinBox
@export var default_loop: CheckButton
@export var default_fade_in: SpinBox
@export var default_fade_out: SpinBox

# -----------------------------------------------------------------------------
# FUNCTIONS
# -----------------------------------------------------------------------------

func _ready() -> void:
	MediaHelpers.add_items_to_tree(tree, MediaHelpers.get_library_path(AUDIO_PATH), AUDIO_EXTENSIONS)


func _on_tree_item_activated() -> void:
	var item: TreeItem = tree.get_selected()
	if item == null || item.get_meta(&"is_directory", false):
		return
	
	var track: Track = preload("res://src/audio/Track.tscn").instantiate()
	track_container.add_child(track)

	var sound_file_path: String = item.get_meta(&"path")
	var error: Error = track.load_sound(sound_file_path, default_volume.value / 100.0, default_loop.button_pressed, default_fade_in.value, default_fade_out.value)

	if error != OK:
		track.queue_free()
