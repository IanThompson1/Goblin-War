extends RigidBody2D

# Called when the node enters the scene tree for the first time.
func _ready():
	pass
	#$Sprite2D.scale = Vector2(.5,.5)

func _on_kill_timeout() -> void:
	queue_free()
