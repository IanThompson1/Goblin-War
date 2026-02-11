extends Node

@onready var player = AudioStreamPlayer.new()

func _ready():
	add_child(player)
	player.stream = load("res://art/music/Battle.mp3")
	player.volume_db = -10
	player.finished.connect(_on_finished)
	player.play()

func _on_finished():
	player.play()
