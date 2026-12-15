extends Node

# Define the list of levels and cut scenes
const game_seq_paths = [
	"res://cut-scenes/intro.tscn",
	#"res://levels/Playgrounds/playground0.tscn",
	#"res://levels/Playgrounds/playground1.tscn",
	#"res://levels/Playgrounds/playground2.tscn",
	"res://cut-scenes/welcome_caves.tscn",
	"res://levels/Caves/01 - Just Walk.tscn",
	"res://levels/Caves/02 - Push Through.tscn",
	"res://levels/Caves/03 - Old Circle.tscn",
	"res://levels/Caves/04 - Co-op 101.tscn",
	"res://levels/Caves/05 - Working Blind.tscn",
	"res://levels/Caves/06 - Mind the Gap.tscn",
	"res://levels/Caves/07 - Out of the Corner.tscn",
	"res://levels/Caves/08 - Lost.tscn",
	"res://levels/Caves/09 - Decisions.tscn",
	"res://levels/Caves/10 - Bring Your Luggage.tscn",
	"res://cut-scenes/welcome_ruins.tscn",
	"res://levels/Ruins/11 - Not My Block.tscn",
	"res://levels/Ruins/12 - Ladders.tscn",
	"res://levels/Ruins/13 - Know Expectations.tscn",
	"res://levels/Ruins/14 - Rod Construction.tscn",
	"res://levels/Ruins/15 - Jump Around.tscn",
	"res://levels/Ruins/16 - Cover-up.tscn",
	"res://levels/Ruins/17 - Halberd.tscn",
	"res://levels/Ruins/18 - Flip Flop.tscn",
	"res://levels/Ruins/19 - Hourglass.tscn",
	"res://levels/Ruins/20 - Fractured Labyrinth.tscn",
	"res://cut-scenes/welcome_bog.tscn",
	"res://levels/Bog/21 - Rolling.tscn",
	"res://levels/Bog/22 - Ooze Maker.tscn",
	"res://levels/Bog/23 - A Fresh Coat.tscn",
	"res://levels/Bog/24 - Listening to Paint Dry.tscn",
	"res://levels/Bog/25 - Back to the Start.tscn",
	"res://levels/Bog/26 - Speedy Delivery.tscn",
	"res://levels/Bog/27 - Not-So-Speedy Delivery.tscn",
	"res://levels/Bog/28 - Acupuncture.tscn",
	"res://levels/Bog/29 - Magic Eraser.tscn",
	"res://levels/Bog/30 - Leroy.tscn",
	"res://cut-scenes/final.tscn",
	"res://cut-scenes/credits.tscn",
	]

# Define which sequence scenes should start various audio entries,
#  with audio names matching AudioStreamPlayer nodes in multilevel
#  (null means no audio)
const game_seq_audio_starts = {
	"res://cut-scenes/intro.tscn" : "hope_and_love",
	#"res://cut-scenes/welcome_caves.tscn" : null,
	"res://levels/Caves/01 - Just Walk.tscn" : "caves_playlist",
	#"res://cut-scenes/welcome_ruins.tscn" : null,
	"res://levels/Ruins/11 - Not My Block.tscn" : "ruins_playlist",
	#"res://cut-scenes/welcome_bog.tscn" : null,
	"res://levels/Bog/21 - Rolling.tscn" : "bog_playlist",
	"res://levels/Bog/30 - Leroy.tscn" : "false_reverie"
}
	
# Track level numbers of the scenes
var scene_level_numbers = []
	# ^ list mapping scene positions to level numbers,
	# with levels 1-indexed and 0 as a flag for cut scenes
var total_num_levels = 0
	
# Status variables
var game_seq_idx = 0
var game_seq_scene
var current_layer_menu = ""

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	
	# Confirm that the level paths are all valid
	#  and precompute their level numbers.
	var level_num = 1
	for path in game_seq_paths:
		assert(ResourceLoader.exists(path),
			"Path \"{0}\" not found.".format([path]))
		if is_level_object_path(path):
			scene_level_numbers.append(level_num)
			level_num += 1
		else:
			scene_level_numbers.append(0)
	total_num_levels = level_num - 1
			
	# Confirm that level audio is attributed to levels that exist
	for path in game_seq_audio_starts:
		assert(path in game_seq_paths,
			("You can't associate audio to a scene ({0})"
			+ " that isn't in Globals.game_seq_paths").format([path]))
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
	

# Indicate if a scene corresponds to an actual level
#  (loads the scene when checking)
func is_level_object_path(scene_path):
	var scene : PackedScene = load(scene_path) 
	var instance := scene.instantiate()
	var out = (instance is Level)
	instance.free()
	return out
	
