extends StaticBody2D

var plasma_scene = preload("res://Towers/plasma.tscn")

var is_shooting: bool = false
var max_health: float = 10
var health: float = 10
var damage: float = 1
var reload: float = 1.0
var range: int = 10
var targets: Array = []
var gold: int = 100
var level: int = 1
var target_air: bool = true
var toggle: bool = false

func _ready() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][5]:
		target_air = false
	if target_air:
		set_collision_mask_value(4, true)
		$Area2D.set_collision_mask_value(4, true)
	else:
		set_collision_mask_value(4, false)
		$Area2D.set_collision_mask_value(4, false)
	is_shooting = false
	set_stats()
	gold = Gamestate.tower_plasma_gold

func upgrade() -> void:
	if not visible:
		return
	level += 1
	set_stats()

func target_upgrade() -> void:
	level += 1
	set_stats()

func set_stats() -> void:
	if level >= 11:
		print("max tower")
		return
	var health_dif = Gamestate.tower_plasma[level-1][Gamestate.tower_stat.maxhealth]-max_health
	max_health = Gamestate.tower_plasma[level-1][Gamestate.tower_stat.maxhealth]
	health += health_dif
	damage = Gamestate.tower_plasma[level-1][Gamestate.tower_stat.damage]
	reload = Gamestate.tower_plasma[level-1][Gamestate.tower_stat.reload]
	var scal = Gamestate.tower_plasma[level-1][Gamestate.tower_stat.range]
	$Area2D.scale = Vector2(scal, scal)
	$Shoot.wait_time = reload
	$TextureProgressBar.value = float(health/max_health) * 42 + 30
	$Label.text = str(level)

func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("goblin"):
		targets.append(body)
	if is_shooting == false:
		is_shooting = true
		$Shoot.start()
		_on_shoot_timeout()

func _on_area_2d_body_exited(body: Node2D) -> void:
	if body.is_in_group("goblin"):
		targets.erase(body)

func _on_shoot_timeout() -> void:
	toggle = !toggle
	if Gamestate.freeze_active and toggle:
		return
	if not visible:
		return
	#check for number of targets
	if targets.size() == 0:
		is_shooting = false
		$Shoot.stop()
		return
	# find first enemy
	var first = targets[0]
	for i in targets.size():
		if targets[i].progress > first.progress:
			first = targets[i]
	#check taunt 
	if Gamestate.upgrades[Gamestate.upgrade_stat.mini][2]:
		for i in targets.size():
			if targets[i].mini:
				first = targets[i]
	# fire at closest enemy
	var plasma = plasma_scene.instantiate()
	var tower_pos = get_global_position()
	var goblin_pos = first.get_global_position()
	if first.get_collision_layer_value(4):
		goblin_pos += Vector2(0,-50)
	if target_air:
		plasma.attack_air(true)
	plasma.position = position
	
	plasma.damage = damage
	
	var direction = (goblin_pos-tower_pos).normalized()

	# Calculate the angle in radians
	var angle = direction.angle() #atan2(direction.y, direction.x)
	plasma.rotation = angle+(PI/2)
	
	# Choose the velocity for the plasma.
	plasma.velocity = direction * 700
	get_parent().call_deferred("add_child",plasma)

func deal_damage(damage):
	health -= damage
	if health <= 0:
		get_parent().add_money(gold)
		queue_free()
	$TextureProgressBar.value = float(health/max_health) * 42 + 30
