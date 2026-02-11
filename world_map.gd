extends Node2D

var min_range = 1
var cur_level = 0

func _ready() -> void:
	get_tree().paused = false
	for i in range(1, 11):
		if Gamestate.highest_level >= i:
			get_node("level"+str(i)).show()
		else:
			get_node("level"+str(i)).hide()
	
	for i in range(1, 11):
		if Gamestate.levelstars[i-1] > 0:
			get_node("level"+str(i)+"/star1").texture = load("res://art/yestar.png")
		else:
			get_node("level"+str(i)+"/star1").texture = load("res://art/unstar.png")
		if Gamestate.levelstars[i-1] > 1:
			get_node("level"+str(i)+"/star2").texture = load("res://art/yestar.png")
		else:
			get_node("level"+str(i)+"/star2").texture = load("res://art/unstar.png")
		if Gamestate.levelstars[i-1] > 2:
			get_node("level"+str(i)+"/star3").texture = load("res://art/yestar.png")
		else:
			get_node("level"+str(i)+"/star3").texture = load("res://art/unstar.png")

func _on_upgrades_pressed() -> void:
	Loader.load_upgrades()
	
func _on_tutorial_pressed() -> void:
	Loader.load_tutorial()

func _on_level_1_pressed() -> void:
	$LevelInfo.show()
	info(1)

func _on_level_2_pressed() -> void:
	$LevelInfo.show()
	info(2)

func _on_level_3_pressed() -> void:
	$LevelInfo.show()
	info(3)

func _on_level_4_pressed() -> void:
	$LevelInfo.show()
	info(4)

func _on_level_5_pressed() -> void:
	$LevelInfo.show()
	info(5)

func _on_level_6_pressed() -> void:
	$LevelInfo.show()
	info(6)

func _on_level_7_pressed() -> void:
	$LevelInfo.show()
	info(7)

func _on_level_8_pressed() -> void:
	$LevelInfo.show()
	info(8)

func _on_level_9_pressed() -> void:
	$LevelInfo.show()
	info(9)

func _on_level_10_pressed() -> void:
	$LevelInfo.show()
	info(10)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		_on_back_pressed()

func _on_back_pressed() -> void:
	Loader.load_title()

func info(level) -> void:
	get_tree().paused = true
	cur_level = level
	$LevelInfo/Label.text = "LEVEL"+str(level)
	if Gamestate.levelstars[level-1] > 0:
		$LevelInfo/Challenge.show()
	else:
		$LevelInfo/Challenge.hide()

func _on_play_pressed() -> void:
	Loader.load_level(cur_level)

func _on_close_pressed() -> void:
	$LevelInfo.hide()
	get_tree().paused = false

func _on_challenge_pressed() -> void:
	Loader.load_challenge_level(cur_level, 1)
