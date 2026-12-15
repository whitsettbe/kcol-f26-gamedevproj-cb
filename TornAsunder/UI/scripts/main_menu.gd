extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Opens first level/cut scene
func _on_newgame_pressed() -> void:
	Globals.game_seq_idx = 0
	get_tree().change_scene_to_file("res://scenes/multilevel.tscn")

# Opens the current level/cut scene
func _on_continue_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/multilevel.tscn")

# Quits the game.
func _on_quit_pressed() -> void:
	get_tree().quit()
