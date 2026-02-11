extends Node2D


var duration := 1.0  # seconds
var rise_distance := 40.0

var start_pos: Vector2
var end_pos: Vector2
var elapsed := 0.0

func _ready():
	start_pos = global_position
	end_pos = start_pos - Vector2(0, rise_distance)

func setup(text: String, color := Color.WHITE):
	$Label.text = text
	$Label.modulate = color

func _process(delta):
	elapsed += delta
	var t = elapsed / duration

	# Move upward
	global_position = start_pos.lerp(end_pos, t)
	# Fade out
	$Label.modulate.a = 1.0 - t

	if t >= 1.0:
		queue_free()
