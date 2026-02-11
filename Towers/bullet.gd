extends RigidBody2D

var damage = 0
var has_hit = 0

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func attack_air(yes):
	set_collision_mask_value(4, yes)
	$Area2D.set_collision_mask_value(4, yes)

func attack_ground(yes):
	set_collision_mask_value(2, yes)
	$Area2D.set_collision_mask_value(2, yes)

func _on_kill_timeout() -> void:
	queue_free()

func _on_area_2d_body_entered(body: Node2D) -> void:
	if has_hit or not body.is_in_group("goblin"):
		return
	has_hit = true
	body.take_damage(damage)
	queue_free()
