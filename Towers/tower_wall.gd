extends StaticBody2D

var bullet_scene = preload("res://Towers/bullet.tscn")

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

func _ready() -> void:
	set_stats()
	gold = Gamestate.tower_wall_gold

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
	var health_dif = Gamestate.tower_wall[level-1][Gamestate.tower_stat.maxhealth]-max_health
	max_health = Gamestate.tower_wall[level-1][Gamestate.tower_stat.maxhealth]
	health += health_dif
	$TextureProgressBar.value = float(health/max_health) * 42 + 30
	$Label.text = str(level)

func deal_damage(damage):
	health -= damage
	if health <= 0:
		get_parent().add_money(gold)
		queue_free()
	$TextureProgressBar.value = float(health/max_health) * 42 + 30

func _on_regen_timeout() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][1]:
		if Gamestate.freeze_active:
			health += (level/2.0)*0.75
		else:
			health += level*1.75
	else:
		if Gamestate.freeze_active:
			health += level/2.0
		else:
			health += level
	if health > max_health:
		health = max_health
	$TextureProgressBar.value = float(health/max_health) * 42 + 30
