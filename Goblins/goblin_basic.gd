extends CharacterBody2D
var path_follow: PathFollow2D
var max_health: float = 10
var health: float = 10
var damage: int = 1 
var speed: int = 0
var level: int = 1
var current_state: state = state.moving
var progress: float = 0
var tower: StaticBody2D = null
var gold: int = 10
var last_pos: = Vector2.ZERO
var mini: bool = true
var moving: bool = false
var slow: float = 1

enum state{
	moving,
	attacking
}

func _ready():
	level = Gamestate.goblin_basic_level
	match level:
		0,1,2:
			$AnimatedSprite2D.play("walk1")
		3,4,5:
			$AnimatedSprite2D.play("walk2")
		6,7,8:
			$AnimatedSprite2D.play("walk3")
		_:
			$AnimatedSprite2D.play("walk4")
	max_health = Gamestate.goblin_basic[level][Gamestate.goblin_stat.maxhealth]
	health = Gamestate.goblin_basic[level][Gamestate.goblin_stat.maxhealth]
	damage = Gamestate.goblin_basic[level][Gamestate.goblin_stat.damage]
	speed = Gamestate.goblin_basic[level][Gamestate.goblin_stat.speed]
	gold = ceil((Gamestate.goblin_basic[level][Gamestate.goblin_stat.cost] / Gamestate.goblin_basic[level][Gamestate.goblin_stat.count])/2)
	$TextureProgressBar.value = float(health/max_health) * 41 + 31

func _process(delta):
	match current_state:
		state.moving:
			if path_follow:
				path_follow.progress += ((70 + speed*10)*slow) * delta
				global_position = path_follow.global_position
				progress = path_follow.progress_ratio
			if path_follow.progress_ratio >= 0.99:
				kill()
		state.attacking:
			pass
		_:
			print("goblin lost")

	var movement = global_position - last_pos
	if movement.x > 0.1:
		$AnimatedSprite2D.flip_h = false
		if not moving:
			match level:
				0,1,2:
					$AnimatedSprite2D.play("walk1")
				3,4,5:
					$AnimatedSprite2D.play("walk2")
				6,7,8:
					$AnimatedSprite2D.play("walk3")
				_:
					$AnimatedSprite2D.play("walk4")
			moving = true
	elif movement.x < -0.1:
		$AnimatedSprite2D.flip_h = true
		if not moving:
			match level:
				0,1,2:
					$AnimatedSprite2D.play("walk1")
				3,4,5:
					$AnimatedSprite2D.play("walk2")
				6,7,8:
					$AnimatedSprite2D.play("walk3")
				_:
					$AnimatedSprite2D.play("walk4")
			moving = true
	else:
		$AnimatedSprite2D.stop()
		moving = false
	last_pos = global_position

func kill():
	if Gamestate.upgrades[Gamestate.upgrade_stat.basic][1]:
		get_parent().get_parent().get_parent().add_income(.1,false)
	queue_free()


func _on_area_2d_body_entered(body: Node2D) -> void:
	if body.is_in_group("tower") and body.visible:
		tower = body
		$Attack.start()
		_on_attack_timeout()
		current_state = state.attacking

func take_damage(amount) -> void:
	health -= amount
	if health <= 0:
		kill()
	$TextureProgressBar.value = float(health/max_health) * 41 + 31

func _on_attack_timeout() -> void:
	if tower == null:
		current_state = state.moving
		return
	tower.deal_damage(damage)
