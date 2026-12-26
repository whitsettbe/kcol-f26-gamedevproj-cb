extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hide()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

# Opens the layer menu	
func open():
	if(get_parent().get_node("PanelContainer") != null):
		get_parent().get_node("PanelContainer").hide()
	show()
	$Button_manager.get_child(1).grab_focus()

# Resuming can skip Back while a layer's level list is open.
func close() -> void:
	hide()
	$"Caves Navigator".hide()
	$"Ruins Navigator".hide()
	$"Bog Navigator".hide()
	$playground_navigator.hide()
	$Button_manager.show()
	Globals.current_layer_menu = ""

# Closes the layer menu
func _on_back_pressed() -> void:
	close()
	if(get_parent().get_node("PanelContainer") != null):
		get_parent().get_node("PanelContainer").show()
		get_parent().get_child(0).get_child(0).get_child(0).grab_focus()
	else:
		get_parent().get_child(1).get_child(0).grab_focus()
