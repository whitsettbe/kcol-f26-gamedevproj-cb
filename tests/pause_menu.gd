extends SceneTree

# After importing the project, run from the repository root:
# godot --headless --path TornAsunder --script ../tests/pause_menu.gd
func _initialize() -> void:
	await process_frame
	var failed := false
	for key in [KEY_ESCAPE, KEY_DELETE]:
		var menu = load("res://UI/scenes/pause_menu.tscn").instantiate()
		root.add_child(menu)
		var error := await check_reopen(menu, key)
		if not error.is_empty():
			push_error(OS.get_keycode_string(key) + ": " + error)
			failed = true
		paused = false
		menu.free()
	quit(1 if failed else 0)


func tap(key: Key) -> void:
	for pressed in [true, false]:
		var event := InputEventKey.new()
		event.physical_keycode = key
		event.pressed = pressed
		Input.parse_input_event(event)
		await process_frame


func check_reopen(menu: Control, key: Key) -> String:
	var buttons := menu.get_node("PanelContainer/VBoxContainer")
	var layers := menu.get_node("Layer Navigator")
	var caves := layers.get_node("Button_manager/Caves")

	await tap(key)
	buttons.get_node("Levels").pressed.emit()
	if not paused or not caves.has_focus():
		return "Levels did not open"
	if key == KEY_DELETE:
		caves.pressed.emit()
		await process_frame
		if not layers.get_node("Caves Navigator").is_visible_in_tree():
			return "Caves did not open"

	await tap(key)
	if paused or menu.visible:
		return "Gameplay did not resume"
	await tap(key)
	if not paused or layers.visible or not buttons.get_node("Resume").has_focus():
		return "Pause did not reopen on Resume"

	buttons.get_node("Levels").pressed.emit()
	await process_frame
	if not caves.is_visible_in_tree() or not caves.has_focus():
		return "Levels did not reopen on the layer choices"
	if root.get_node("Globals").current_layer_menu != "":
		return "The previous layer is still selected"
	return ""
