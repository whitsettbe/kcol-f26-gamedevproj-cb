extends CanvasLayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if not visible:
		return
	
	var cur_level_path = Globals.game_seq_paths[Globals.game_seq_idx]
	var level_num = Globals.scene_level_numbers[Globals.game_seq_idx]

	get_child(3).text = str(level_num) + "/" + str(Globals.total_num_levels)
	get_child(4).text = cur_level_path.replace("res://levels/", "").replace(".tscn", "")
