extends Node
#where all of the scene loading/unloading happens
func load_story() -> void:
	get_tree().change_scene_to_file("res://Levels/story.tscn")

func load_world_map() -> void:
	get_tree().change_scene_to_file("res://world_map.tscn")
	Gamestate.save_game()

func load_upgrades() -> void:
	get_tree().change_scene_to_file("res://upgrade_menu.tscn")

func load_tutorial() -> void:
	Gamestate.current_level = 0
	get_tree().change_scene_to_file("res://Levels/Tutorial.tscn")

func load_level(level) -> void:
	Gamestate.save_game()
	if Gamestate.highest_level >= level:
		get_tree().change_scene_to_file("res://Levels/level_"+ str(level) +".tscn")
		Gamestate.current_level = level

func load_end() -> void:
	get_tree().change_scene_to_file("res://Levels/end.tscn")

func load_challenge_level(level, challenge) -> void:
	if challenge == 1:
		get_tree().change_scene_to_file("res://Levels/level_"+ str(level) +"A.tscn")
		Gamestate.current_level = level
	elif challenge == 2:
		get_tree().change_scene_to_file("res://Levels/level_"+ str(level) +"B.tscn")
		Gamestate.current_level = level

func load_title() -> void:
	get_tree().change_scene_to_file("res://title_screen.tscn")
