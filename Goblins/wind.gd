extends RigidBody2D

var kill_time = 1

# Called when the node enters the scene tree for the first time.
func _ready():
	$Kill.wait_time = kill_time
	$Kill.start()
	
func _process(delta: float) -> void:
	$Sprite2D.rotation += .5

func _on_kill_timeout() -> void:
	queue_free()
