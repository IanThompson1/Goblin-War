extends Area2D

var damage = 0
var has_hit = 0
var num_targets = 3
var velocity = Vector2(0,0)

# Called when the node enters the scene tree for the first time.
func _ready():
	pass

func _process(delta: float) -> void:
	position += velocity * delta

func attack_air(yes):
	set_collision_mask_value(4, yes)

func _on_kill_timeout() -> void:
	queue_free()

func _on_body_entered(body: Node2D) -> void:
	if has_hit > num_targets or not body.is_in_group("goblin"):
		return
	has_hit += 1
	body.take_damage(damage)
	if has_hit == num_targets:
		queue_free()
