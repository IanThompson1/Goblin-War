extends Node2D

func _ready() -> void:
	$Message.hide()
	if Gamestate.sound:
		$Sound.text = "Sound"
		MusicManager.player.volume_db = -100
	else:
		$Sound.text = "Mute"
		MusicManager.player.volume_db = -10

func _on_clear_pressed() -> void:
	$Message.show()

func _on_no_pressed() -> void:
	$Message.hide()

func _on_yes_pressed() -> void:
	$Message.hide()
	Gamestate.clear_data()

func _on_sound_pressed() -> void:
	if Gamestate.sound:
		Gamestate.sound = false
	else:
		Gamestate.sound = true
	_ready()

func _on_start_pressed() -> void:
	Gamestate.load_game()
	Loader.load_story()
