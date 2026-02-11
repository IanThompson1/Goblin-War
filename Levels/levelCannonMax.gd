extends Node2D

var floating_text_scene = preload("res://artfont/floating_text.tscn")
var plasma_tower = preload("res://Towers/tower_plasma.tscn")
var air_tower = preload("res://Towers/tower_air.tscn")
var cannon_tower = preload("res://Towers/tower_cannon.tscn")

var BasicGoblinScene = preload("res://Goblins/goblin_basic.tscn")
var MiniOrcScene = preload("res://Goblins/mini_orc.tscn")
var ArcherGoblinScene = preload("res://Goblins/goblin_archer.tscn")
var SwarmGobolinScene = preload("res://Goblins/goblin_swarm.tscn")
var FlightGoblinScene = preload("res://Goblins/goblin_flight.tscn")
var MegaOrcScene = preload("res://Goblins/mega_orc.tscn")

var this_level = Gamestate.current_level
var total_money: float = 100
var basic_goblin_ready = 0
var mini_orc_ready = 0
var goblin_archer_ready = 0
var goblin_swarm_ready = 0
var goblin_flight_ready = 0
var mega_orc_ready = 0
var income_ready = [0,0,0,0]
var total_income: float = 20
var upgrades: int = 0
var game_over: bool = false
var mouse_basic = 0
var mouse_mini = 0
var mouse_archer = 0
var mouse_swarm = 0
var mouse_flight = 0
var mouse_mega = 0
var power_money_ready = false
var power_freeze_ready = false

func _ready() -> void:
	get_tree().paused = true
	Gamestate.upgrades_changed()
	total_income = Gamestate.initial_income
	this_level = Gamestate.current_level
	match this_level:
		1: 
			Gamestate.goblin_basic_max_level = 3
		2: 
			Gamestate.goblin_basic_max_level = 3
			Gamestate.mini_orc_max_level = 2
			$TowerWall.upgrade()
		3: 
			Gamestate.goblin_basic_max_level = 4
			Gamestate.mini_orc_max_level = 4
			Gamestate.goblin_swarm_max_level = 3
			$TowerRanger.upgrade()
		4: 
			Gamestate.goblin_basic_max_level = 5
			Gamestate.mini_orc_max_level = 5
			Gamestate.goblin_swarm_max_level = 4
			Gamestate.goblin_archer_max_level = 3
		5: 
			Gamestate.goblin_basic_max_level = 6
			Gamestate.mini_orc_max_level = 6
			Gamestate.goblin_swarm_max_level = 5
			Gamestate.goblin_archer_max_level = 4
			Gamestate.goblin_flight_max_level = 3
			upgrade_all()
		6: 
			Gamestate.goblin_basic_max_level = 7
			Gamestate.mini_orc_max_level = 7
			Gamestate.goblin_swarm_max_level = 7
			Gamestate.goblin_archer_max_level = 5
			Gamestate.goblin_flight_max_level = 4
			Gamestate.mega_orc_max_level = 1
			upgrade_all()
		7: 
			Gamestate.goblin_basic_max_level = 8
			Gamestate.mini_orc_max_level = 8
			Gamestate.goblin_swarm_max_level = 8
			Gamestate.goblin_archer_max_level = 7
			Gamestate.goblin_flight_max_level = 5
			Gamestate.mega_orc_max_level = 3
			upgrade_all()
		8: 
			Gamestate.goblin_basic_max_level = 9
			Gamestate.mini_orc_max_level = 9
			Gamestate.goblin_swarm_max_level = 9
			Gamestate.goblin_archer_max_level = 8
			Gamestate.goblin_flight_max_level = 7
			Gamestate.mega_orc_max_level = 5
			upgrade_all()
		9: 
			Gamestate.goblin_basic_max_level = 10
			Gamestate.mini_orc_max_level = 10
			Gamestate.goblin_swarm_max_level = 10
			Gamestate.goblin_archer_max_level = 9
			Gamestate.goblin_flight_max_level = 8
			Gamestate.mega_orc_max_level = 7
			upgrade_all()
			upgrade_all()
		10: 
			Gamestate.goblin_basic_max_level = 10
			Gamestate.mini_orc_max_level = 10
			Gamestate.goblin_archer_max_level = 10
			Gamestate.goblin_swarm_max_level = 10
			Gamestate.goblin_flight_max_level = 10
			Gamestate.mega_orc_max_level = 10
			upgrade_all()
			upgrade_all()
			upgrade_all()
		_:
			Gamestate.goblin_basic_max_level = 3
			Gamestate.mini_orc_max_level = 3
			Gamestate.goblin_archer_max_level = 3
			Gamestate.goblin_swarm_max_level = 3
			Gamestate.goblin_flight_max_level = 3
			Gamestate.mega_orc_max_level = 3
	if this_level > 2:
		for i in range(this_level-2):
			$TowerCastle.upgrade()
	Gamestate.goblin_basic_level = 0
	Gamestate.mini_orc_level = 0
	Gamestate.goblin_archer_level = 0
	Gamestate.goblin_swarm_level = 0
	Gamestate.goblin_flight_level = 0
	Gamestate.mega_orc_level = 0
	basic_goblin_ready = 0
	mini_orc_ready = 0
	goblin_archer_ready = 0
	goblin_swarm_ready = 0
	goblin_flight_ready = 0
	mega_orc_ready = 0
	income_ready = [0,0,0,0]
	total_money = Gamestate.starting_money[this_level]
	upgrades = 0
	$Night.show()
	
	if this_level < 2:
		$TowerCastle.shoot = false
		$TowerCastle._ready()
	$GameTimer.wait_time = Gamestate.game_length[this_level]
	$GameTimer.start()
	$MoneyTimer.wait_time = Gamestate.gold_length
	$MoneyTimer.start()
	#$BasicGoblinButton.hide()
	#$GoblinArcherButton.hide()
	#$GoblinSwarmButton.hide()
	#$MiniOrcButton.hide()
	#$MegaOrcButton.hide()
	$BasicGoblinButton/BasicGoblinTimer.wait_time = Gamestate.goblin_basic_delay
	$MiniOrcButton/MiniOrcTimer.wait_time = Gamestate.mini_orc_delay
	$GoblinArcherButton/GoblinArcherTimer.wait_time = Gamestate.goblin_archer_delay
	$GoblinSwarmButton/GoblinSwarmTimer.wait_time = Gamestate.goblin_swarm_delay
	$GoblinFlightButton/GoblinFlightTimer.wait_time = Gamestate.goblin_flight_delay/2
	$MegaOrcButton/MegaOrcTimer.wait_time = Gamestate.mega_orc_delay
	$PowerMoney/PowerMoneyTimer.wait_time = Gamestate.power_money_delay
	$PowerFreeze/PowerFreezeTimer.wait_time = Gamestate.power_freeze_delay
	$PowerFreeze/PowerFreezeTimerActive.wait_time = Gamestate.power_freeze_active
	$PowerMoney/PowerMoneyTimer.start()
	$PowerFreeze/PowerFreezeTimer.start()
	$PowerFreeze/Time.text = ""
	
	$Income/IncomeTimer.wait_time = Gamestate.income_period
	for i in range(1, 5):#income delay times
		get_node("Income"+str(i)+"/Timer").wait_time = Gamestate.income_delay[i-1]
		get_node("Income"+str(i)+"/Timer").start()
		get_node("Income"+str(i)+"/income").text = "+" + str(Gamestate.income_gain[i-1])
		get_node("Income"+str(i)+"/cost").text = "("+str(Gamestate.income_cost[i-1])+")"
	$BasicGoblinButton/BasicGoblinTimer.start()
	$MiniOrcButton/MiniOrcTimer.start()
	$GoblinArcherButton/GoblinArcherTimer.start()
	$GoblinSwarmButton/GoblinSwarmTimer.start()
	$GoblinFlightButton/GoblinFlightTimer.start()
	$MegaOrcButton/MegaOrcTimer.start()
	
	var towers = get_tree().get_nodes_in_group("tower")
	for i in range(towers.size()):
		if not towers[i].is_in_group("castle"):
			var pos = towers[i].position
			towers[i].queue_free()
			var newtower = cannon_tower.instantiate()
			newtower.position = pos
			get_tree().current_scene.add_child(newtower)

	for i in range(11):
		upgrade_towers()
		upgrades += 1
	
	reset_ui()

func reset_ui() -> void:
	$GameTimeProgressBar.value = ((Gamestate.game_length[this_level]-$GameTimer.time_left)/Gamestate.game_length[this_level]) * 251 + 9
	$MoneyProgressBar.value = 100#((Gamestate.gold_length-$MoneyTimer.time_left)/Gamestate.gold_length) * 83 + 7
	$BasicGoblinButton/TimerProgressBar.value = ($BasicGoblinButton/BasicGoblinTimer.time_left/Gamestate.goblin_basic_delay) * 100
	$MiniOrcButton/TimerProgressBar.value = ($MiniOrcButton/MiniOrcTimer.time_left/Gamestate.mini_orc_delay) * 100
	$GoblinArcherButton/TimerProgressBar.value = ($GoblinArcherButton/GoblinArcherTimer.time_left/Gamestate.goblin_archer_delay) * 100
	$GoblinSwarmButton/TimerProgressBar.value = ($GoblinSwarmButton/GoblinSwarmTimer.time_left/Gamestate.goblin_swarm_delay) * 100
	$GoblinFlightButton/TimerProgressBar.value = ($GoblinFlightButton/GoblinFlightTimer.time_left/(Gamestate.goblin_flight_delay/2)) * 100
	$MegaOrcButton/TimerProgressBar.value = ($MegaOrcButton/MegaOrcTimer.time_left/Gamestate.mega_orc_delay) * 100
	$PowerMoney/TextureProgressBar.value = ($PowerMoney/PowerMoneyTimer.time_left/Gamestate.power_money_delay) * 88 + 6
	$PowerFreeze/TextureProgressBar.value = ($PowerFreeze/PowerFreezeTimer.time_left/Gamestate.power_freeze_delay) * 88 + 6
	if Gamestate.freeze_active:
		$PowerFreeze/Time.text = str(int(ceil($PowerFreeze/PowerFreezeTimerActive.time_left)))
	else:
		$PowerFreeze/Time.text = ""
	for i in range(1, 5):#income delay times
		get_node("Income"+str(i)+"/TextureProgressBar").value = (get_node("Income"+str(i)+"/Timer").time_left/Gamestate.income_delay[i-1]) * 100
	$Money.text = "$"+str(snapped(total_money, 0.1))
	$Income.text = "^"+str(snapped(total_income, 0.01))+"("+str(int(Gamestate.income_period)-int($Income/IncomeTimer.time_left))+")"
	$Night.self_modulate.a = float($GameTimer.time_left/Gamestate.game_length[this_level])
	if Gamestate.goblin_basic_level == Gamestate.goblin_basic_max_level-1:
		$BasicGoblinButton/BasicGoblinUpgrade.text = "MAX"
	else:
		$BasicGoblinButton/BasicGoblinUpgrade.text = "UPGRADE("+str(int(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.upgrade_cost]))+")"
	if mouse_basic == 0:
		$BasicGoblinButton/Count.text = "X"+ str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.count])
		$BasicGoblinButton/Cost.text = str(int(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost]))
		$BasicGoblinButton/Speed.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.speed])
		$BasicGoblinButton/Health.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.maxhealth])
		$BasicGoblinButton/Damage.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.damage])
		$BasicGoblinButton/Level.text = str(Gamestate.goblin_basic_level+1)

	if Gamestate.mini_orc_level == Gamestate.mini_orc_max_level-1:
		$MiniOrcButton/MiniOrcUpgrade.text = "MAX"
	else:
		$MiniOrcButton/MiniOrcUpgrade.text = "UPGRADE("+str(int(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.upgrade_cost]))+")"
	if mouse_mini == 0:
		$MiniOrcButton/Count.text = "X"+ str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.count])
		$MiniOrcButton/Cost.text = str(int(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.cost]))
		$MiniOrcButton/Speed.text = str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.speed])
		$MiniOrcButton/Health.text = str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.maxhealth])
		$MiniOrcButton/Damage.text = str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.damage])
		$MiniOrcButton/Level.text = str(Gamestate.mini_orc_level+1)
	
	if Gamestate.goblin_archer_level == Gamestate.goblin_archer_max_level-1:
		$GoblinArcherButton/GoblinArcherUpgrade.text = "MAX"
	else:
		$GoblinArcherButton/GoblinArcherUpgrade.text = "UPGRADE("+str(int(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.upgrade_cost]))+")"
	if mouse_archer == 0:
		$GoblinArcherButton/Count.text = "X"+ str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.count])
		$GoblinArcherButton/Cost.text = str(int(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.cost]))
		$GoblinArcherButton/Speed.text = str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.speed])
		$GoblinArcherButton/Health.text = str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.maxhealth])
		$GoblinArcherButton/Damage.text = str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.damage])
		$GoblinArcherButton/Level.text = str(Gamestate.goblin_archer_level+1)
	
	if Gamestate.goblin_swarm_level == Gamestate.goblin_swarm_max_level-1:
		$GoblinSwarmButton/GoblinSwarmUpgrade.text = "MAX"
	else:
		$GoblinSwarmButton/GoblinSwarmUpgrade.text = "UPGRADE("+str(int(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.upgrade_cost]))+")"
	if mouse_swarm == 0:
		$GoblinSwarmButton/Count.text = "X"+ str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.count])
		$GoblinSwarmButton/Cost.text = str(int(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.cost]))
		$GoblinSwarmButton/Speed.text = str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.speed])
		$GoblinSwarmButton/Health.text = str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.maxhealth])
		$GoblinSwarmButton/Damage.text = str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.damage])
		$GoblinSwarmButton/Level.text = str(Gamestate.goblin_swarm_level+1)
	
	if Gamestate.goblin_flight_level == Gamestate.goblin_flight_max_level-1:
		$GoblinFlightButton/GoblinFlightUpgrade.text = "MAX"
	else:
		$GoblinFlightButton/GoblinFlightUpgrade.text = "UPGRADE("+str(int(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.upgrade_cost]))+")"
	if mouse_flight == 0:
		$GoblinFlightButton/Count.text = "X"+ str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.count])
		$GoblinFlightButton/Cost.text = str(int(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.cost]))
		$GoblinFlightButton/Speed.text = str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.speed])
		$GoblinFlightButton/Health.text = str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.maxhealth])
		$GoblinFlightButton/Damage.text = str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.damage])
		$GoblinFlightButton/Level.text = str(Gamestate.goblin_flight_level+1)
	
	if Gamestate.mega_orc_level == Gamestate.mega_orc_max_level-1:
		$MegaOrcButton/MegaOrcUpgrade.text = "MAX"
	else:
		$MegaOrcButton/MegaOrcUpgrade.text = "UPGRADE("+str(int(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.upgrade_cost]))+")"
	if mouse_mega == 0:
		$MegaOrcButton/Count.text = "X"+ str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.count])
		$MegaOrcButton/Cost.text = str(int(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.cost]))
		$MegaOrcButton/Speed.text = str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.speed])
		$MegaOrcButton/Health.text = str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.maxhealth])
		$MegaOrcButton/Damage.text = str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.damage])
		$MegaOrcButton/Level.text = str(Gamestate.mega_orc_level+1)
	
	if (Gamestate.gold_length-$MoneyTimer.time_left) >= (upgrades+1)*floor(Gamestate.gold_length/10):
		upgrades += 1
		upgrade_towers()
		for i in range(1, 11):
			if upgrades >= i:
				get_node("MoneyProgressBar/UpgradeSymbol"+str(i)).texture = load("res://art/tower_upgraded.png")
			else:
				get_node("MoneyProgressBar/UpgradeSymbol"+str(i)).texture = load("res://art/tower_upgrade.png")

func upgrade_all() -> void:
	var towers = get_tree().get_nodes_in_group("tower")
	for i in range(towers.size()):
		if not towers[i].is_in_group("castle"):
			towers[i].upgrade()

func safe_upgrade(tower :String) -> void:
	if get_node(tower) != null:
		get_node(tower).target_upgrade()

func new_tower(s :String) -> void:
	if get_node(s) != null:
		get_node(s).show()
	#get_node(s+"Sprite").hide()

func upgrade_towers() -> void:
	match this_level:
		0:
			print("tutorial")
		1:
			if upgrades == 2:
				upgrade_all()
		2:
			match upgrades:
				2:
					upgrade_all()
				4:
					upgrade_all()
				_:
					pass
		3:
			match upgrades:
				1:
					upgrade_all()
				3:
					upgrade_all()
				5: 
					upgrade_all()
				_:
					pass
		4:
			if upgrades == 2 or upgrades == 4 or upgrades == 6:
				upgrade_all()
		5:
			if upgrades == 3 or upgrades == 5 or upgrades == 6:
				upgrade_all()
		6:
			if upgrades == 2 or upgrades == 4 or upgrades == 6:
				upgrade_all()
		7:
			if upgrades == 1 or upgrades == 3 or upgrades == 5 or upgrades == 6:
				upgrade_all()
		8:
			if upgrades == 1 or upgrades == 2 or upgrades == 3 or upgrades == 5 or upgrades == 7 or upgrades == 9:
				upgrade_all()
		9:
			if upgrades % 2 == 0:
				upgrade_all()
		10:
			if upgrades % 2 == 0:
				upgrade_all()
		_:
			print("non level upgrading")

func _process(delta: float) -> void:
	pass

func _on_basic_goblin_button_pressed() -> void:
	if basic_goblin_ready == 1 and total_money >= Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost]:
		basic_goblin_ready = 0
		add_money(-Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost], false, Gamestate.goblin_basic_level)
		$BasicGoblinButton/BasicGoblinTimer.start()
		var num_gobs = Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.count]
		for i in range(num_gobs):
			var goblin = BasicGoblinScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.rotates = false
			follow.add_child(goblin)
			# Tell goblin which PathFollow2D controls it
			goblin.path_follow = follow
			# Spawn next goblin later
			await get_tree().create_timer(2.0/num_gobs).timeout

func _on_mini_orc_button_pressed() -> void:
	if mini_orc_ready == 1 and total_money >= Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.cost]:
		mini_orc_ready = 0
		add_money(-Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.cost], false, Gamestate.mini_orc_level)
		$MiniOrcButton/MiniOrcTimer.start()
		var num_gobs = Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.count]
		for i in range(num_gobs):
			var goblin = MiniOrcScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.rotates = false
			follow.add_child(goblin)
			goblin.path_follow = follow
			await get_tree().create_timer(2.0/num_gobs).timeout

func _on_goblin_archer_button_pressed() -> void:
	if goblin_archer_ready == 1 and total_money >= Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.cost]:
		goblin_archer_ready = 0
		add_money(-Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.cost], false, Gamestate.goblin_archer_level)
		$GoblinArcherButton/GoblinArcherTimer.start()
		var num_gobs = Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.count]
		for i in range(num_gobs):
			var goblin = ArcherGoblinScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.rotates = false
			follow.add_child(goblin)
			goblin.path_follow = follow
			await get_tree().create_timer(2.0/num_gobs).timeout

func _on_goblin_swarm_button_pressed() -> void:
	if goblin_swarm_ready == 1 and total_money >= Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.cost]:
		goblin_swarm_ready = 0
		add_money(-Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.cost], false, Gamestate.goblin_swarm_level)
		$GoblinSwarmButton/GoblinSwarmTimer.start()
		var num_gobs = Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.count]
		for i in range(num_gobs):
			var goblin = SwarmGobolinScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.rotates = false
			follow.add_child(goblin)
			goblin.path_follow = follow
			await get_tree().create_timer(2.0/num_gobs).timeout

func _on_goblin_flight_button_pressed() -> void:
	if goblin_flight_ready == 1 and total_money >= Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.cost]:
		goblin_flight_ready = 0
		add_money(-Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.cost], false, Gamestate.goblin_flight_level)
		$GoblinFlightButton/GoblinFlightTimer.start()
		var num_gobs = Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.count]
		for i in range(num_gobs):
			var goblin = FlightGoblinScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.rotates = false
			follow.add_child(goblin)
			goblin.path_follow = follow
			await get_tree().create_timer(2.0/num_gobs).timeout

func _on_mega_orc_button_pressed() -> void:
	if mega_orc_ready == 1 and total_money >= Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.cost]:
		mega_orc_ready = 0
		add_money(-Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.cost], false, Gamestate.mega_orc_level)
		$MegaOrcButton/MegaOrcTimer.start()
		var num_gobs = Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.count]
		for i in range(num_gobs):
			var goblin = MegaOrcScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.rotates = false
			follow.add_child(goblin)
			goblin.path_follow = follow
			await get_tree().create_timer(2.0/num_gobs).timeout

func _on_basic_goblin_upgrade_pressed() -> void:
	if total_money >= Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.goblin_basic_level < Gamestate.goblin_basic_max_level-1:
		add_money(-Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.upgrade_cost], true)
		Gamestate.goblin_basic_level += 1
		var texture = "res://art/Gobins/goblin-basic-sprite.png"
		if Gamestate.goblin_basic_level > 2:
			texture = "res://art/Gobins/goblin-basic-sprite2.png"
		if Gamestate.goblin_basic_level > 5:
			texture = "res://art/Gobins/goblin-basic-sprite3.png"
		if Gamestate.goblin_basic_level > 8:
			texture = "res://art/Gobins/goblin-basic-sprite4.png"
		$BasicGoblinButton/Goblin.texture = load(texture)
		_on_basic_goblin_upgrade_mouse_exited()
		reset_ui()
		_on_basic_goblin_upgrade_mouse_entered()

func _on_mini_orc_upgrade_pressed() -> void:
	if total_money >= Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.mini_orc_level < Gamestate.mini_orc_max_level-1:
		add_money(-Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.upgrade_cost], true)
		Gamestate.mini_orc_level += 1
		var texture = "res://art/Gobins/mini-orc-sprite.png"
		if Gamestate.mini_orc_level > 2:
			texture = "res://art/Gobins/mini-orc-sprite2.png"
		if Gamestate.mini_orc_level > 5:
			texture = "res://art/Gobins/mini-orc-sprite3.png"
		if Gamestate.mini_orc_level > 8:
			texture = "res://art/Gobins/mini-orc-sprite4.png"
		$MiniOrcButton/Goblin.texture = load(texture)
		_on_mini_orc_upgrade_mouse_exited()
		reset_ui()
		_on_mini_orc_upgrade_mouse_entered()

func _on_goblin_archer_upgrade_pressed() -> void:
	if total_money >= Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.goblin_archer_level < Gamestate.goblin_archer_max_level-1:
		add_money(-Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.upgrade_cost], true)
		Gamestate.goblin_archer_level += 1
		var texture = "res://art/Gobins/goblin-archer-sprite.png"
		if Gamestate.goblin_archer_level > 2:
			texture = "res://art/Gobins/goblin-archer-sprite2.png"
		if Gamestate.goblin_archer_level > 5:
			texture = "res://art/Gobins/goblin-archer-sprite3.png"
		if Gamestate.goblin_archer_level > 8:
			texture = "res://art/Gobins/goblin-archer-sprite4.png"
		$GoblinArcherButton/Goblin.texture = load(texture)
		_on_goblin_archer_upgrade_mouse_exited()
		reset_ui()
		_on_goblin_archer_upgrade_mouse_entered()

func _on_goblin_swarm_upgrade_pressed() -> void:
	if total_money >= Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.goblin_swarm_level < Gamestate.goblin_swarm_max_level-1:
		add_money(-Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.upgrade_cost], true)
		Gamestate.goblin_swarm_level += 1
		var texture = "res://art/Gobins/goblin-swarm-sprite.png"
		if Gamestate.goblin_swarm_level > 2:
			texture = "res://art/Gobins/goblin-swarm-sprite2.png"
		if Gamestate.goblin_swarm_level > 5:
			texture = "res://art/Gobins/goblin-swarm-sprite3.png"
		if Gamestate.goblin_swarm_level > 8:
			texture = "res://art/Gobins/goblin-swarm-sprite4.png"
		$GoblinSwarmButton/Goblin.texture = load(texture)
		_on_goblin_swarm_upgrade_mouse_exited()
		reset_ui()
		_on_goblin_swarm_upgrade_mouse_entered()

func _on_goblin_flight_upgrade_pressed() -> void:
	if total_money >= Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.goblin_flight_level < Gamestate.goblin_flight_max_level-1:
		add_money(-Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.upgrade_cost], true)
		Gamestate.goblin_flight_level += 1
		var texture = "res://art/Gobins/goblin-flight-sprite.png"
		if Gamestate.goblin_flight_level > 2:
			texture = "res://art/Gobins/goblin-flight-sprite2.png"
		if Gamestate.goblin_flight_level > 5:
			texture = "res://art/Gobins/goblin-flight-sprite3.png"
		if Gamestate.goblin_flight_level > 8:
			texture = "res://art/Gobins/goblin-flight-sprite4.png"
		$GoblinFlightButton/Goblin.texture = load(texture)
		_on_goblin_flight_upgrade_mouse_exited()
		reset_ui()
		_on_goblin_flight_upgrade_mouse_entered()

func _on_mega_orc_upgrade_pressed() -> void:
	if total_money >= Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.mega_orc_level < Gamestate.mega_orc_max_level-1:
		add_money(-Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.upgrade_cost], true)
		Gamestate.mega_orc_level += 1
		var texture = "res://art/Gobins/mega-orc-sprite.png"
		if Gamestate.mega_orc_level > 2:
			texture = "res://art/Gobins/mega-orc-sprite2.png"
		if Gamestate.mega_orc_level > 5:
			texture = "res://art/Gobins/mega-orc-sprite3.png"
		if Gamestate.mega_orc_level > 8:
			texture = "res://art/Gobins/mega-orc-sprite4.png"
		$MegaOrcButton/Goblin.texture = load(texture)
		_on_mega_orc_upgrade_mouse_exited()
		reset_ui()
		_on_mega_orc_upgrade_mouse_entered()

func _on_basic_goblin_timer_timeout() -> void:
	basic_goblin_ready = 1

func _on_mini_orc_timer_timeout() -> void:
	mini_orc_ready = 1

func _on_goblin_archer_timer_timeout() -> void:
	goblin_archer_ready = 1

func _on_goblin_swarm_timer_timeout() -> void:
	goblin_swarm_ready = 1

func _on_goblin_flight_timer_timeout() -> void:
	goblin_flight_ready = 1

func _on_mega_orc_timer_timeout() -> void:
	mega_orc_ready = 1

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		if $PauseMenu.is_visible_in_tree():
			_on_close_pressed()
		else:
			_on_pause_pressed()

func _on_pause_pressed() -> void:
	if game_over:
		return
	get_tree().paused = true
	$PauseMenu.show()

func _on_close_pressed() -> void:
	get_tree().paused = false
	$PauseMenu.hide()

func _on_retry_pressed() -> void:
	get_tree().paused = false
	Loader.load_challenge_level(this_level, 1)

func _on_level_selection_pressed() -> void:
	get_tree().paused = false
	Loader.load_world_map()

func _on_next_pressed() -> void:
	get_tree().paused = false
	Loader.load_level(this_level+1)

func _on_upgrades_pressed() -> void:
	get_tree().paused = false
	Loader.load_upgrades()

#func play_sound(path: String):
	#if Gamestate.sound == 0:
		#return
	#var sfx = AudioStreamPlayer.new()
	#if path == "ice":
		#var crack = randi_range(1, 10)
		#path = "res://sounds/ice_break/crack0"+str(crack)+".mp3"
		#sfx.volume_db = -20
	#else:
		#sfx.volume_db = -10
	#sfx.stream = load(path)
	#add_child(sfx)
	#sfx.play()
	#sfx.finished.connect(Callable(sfx, "queue_free"))

func _on_income_timer_timeout() -> void:
	add_money(total_income)

func _on_u_iupdate_timeout() -> void:
	reset_ui()

func _on_income_1_pressed() -> void:
	if total_money >= Gamestate.income_cost[0] and income_ready[0]:
		add_money(-Gamestate.income_cost[0])
		total_income += Gamestate.income_gain[0]
		$Income1/Timer.start()
		income_ready[0] = 0
func _on_income1_timer_timeout() -> void:
	income_ready[0] = 1

func _on_income_2_pressed() -> void:
	if total_money >= Gamestate.income_cost[1] and income_ready[1]:
		add_money(-Gamestate.income_cost[1])
		total_income += Gamestate.income_gain[1]
		$Income2/Timer.start()
		income_ready[1] = 0
func _on_income2_timer_timeout() -> void:
	income_ready[1] = 1

func _on_income_3_pressed() -> void:
	if total_money >= Gamestate.income_cost[2] and income_ready[2]:
		add_money(-Gamestate.income_cost[2])
		total_income += Gamestate.income_gain[2]
		$Income3/Timer.start()
		income_ready[2] = 0
func _on_income3_timer_timeout() -> void:
	income_ready[2] = 1

func _on_income_4_pressed() -> void:
	if total_money >= Gamestate.income_cost[3] and income_ready[3]:
		add_money(-Gamestate.income_cost[3])
		total_income += Gamestate.income_gain[3]
		$Income4/Timer.start()
		income_ready[3] = 0
func _on_income4_timer_timeout() -> void:
	income_ready[3] = 1

func you_win() -> void:
	game_over = true
	get_tree().paused = true
	Gamestate.levelstars[this_level-1] = 3
	$WinScreen.show()
	
func _on_game_timer_timeout() -> void:
	game_over = true
	get_tree().paused = true
	$LoseScreen.show()

func add_money(amount, upgrade :bool = false, level :int = 0):
	total_money += amount

	# Create floating text near money label
	var text = floating_text_scene.instantiate()
	var money_label = $Money

	# Spawn position slightly above label
	text.global_position = money_label.get_global_position() + Vector2(60, -30)
	if amount > 0:
		text.setup("+" + str(snapped(amount, 0.01)), Color("#ebdd00"))
	else:
		text.setup("" + str(snapped(amount, 0.01)), Color("#ebdd00"))
		add_income(-(amount/50.0)+(level*.1), upgrade)
	get_tree().current_scene.add_child(text)

func add_income(amount, upgrade):
	# Create floating text near money label
	var text = floating_text_scene.instantiate()
	var income_label = $Income

	# Spawn position slightly above label
	text.global_position = income_label.get_global_position() + Vector2(60, -30)
	if upgrade:
		if Gamestate.upgrades[Gamestate.upgrade_stat.money][3]:
			text.setup("+" + str(snapped(amount/4, 0.01)), Color("#25dd00"))
			total_income += amount/4
		else:
			text.setup("", Color("#25dd00"))
			total_income += 0
	else:
		text.setup("+" + str(snapped(amount, 0.01)), Color("#25dd00"))
		total_income += amount
	get_tree().current_scene.add_child(text)

func _on_basic_goblin_upgrade_mouse_entered() -> void:
	mouse_basic = 1
	if Gamestate.goblin_basic_level >= Gamestate.goblin_basic_max_level-1:
		return
	mouse_in("basic")

func _on_basic_goblin_upgrade_mouse_exited() -> void:
	mouse_basic = 0
	$BasicGoblinButton/Count.add_theme_color_override("font_color",Color("Black"))
	$BasicGoblinButton/Speed.add_theme_color_override("font_color",Color("#008200"))
	$BasicGoblinButton/Speed.add_theme_font_size_override("font_size", 22)
	$BasicGoblinButton/Health.add_theme_color_override("font_color",Color("#14a8fe"))
	$BasicGoblinButton/Health.add_theme_font_size_override("font_size", 22)
	$BasicGoblinButton/Damage.add_theme_color_override("font_color",Color("#f91b1b"))
	$BasicGoblinButton/Damage.add_theme_font_size_override("font_size", 22)

func mouse_in(type :String) -> void:
	match type:
		"basic":
			if Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.count] > Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.count]:
				$BasicGoblinButton/Count.text = "X"+str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.count]) + ">" + str(Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.count])
				$BasicGoblinButton/Count.add_theme_color_override("font_color",Color("Yellow"))
			if Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.cost] > Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost]:
				$BasicGoblinButton/Cost.text = str(int(Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.cost]))
			if Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.speed] > Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.speed]:
				$BasicGoblinButton/Speed.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.speed])+">"+str(Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.speed])
				$BasicGoblinButton/Speed.add_theme_color_override("font_color",Color("Yellow"))
				$BasicGoblinButton/Speed.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.maxhealth] > Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.maxhealth]:
				$BasicGoblinButton/Health.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.maxhealth])+">"+str(Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.maxhealth])
				$BasicGoblinButton/Health.add_theme_color_override("font_color",Color("Yellow"))
				$BasicGoblinButton/Health.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.damage] > Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.damage]:
				$BasicGoblinButton/Damage.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.damage])+">"+str(Gamestate.goblin_basic[Gamestate.goblin_basic_level+1][Gamestate.goblin_stat.damage])
				$BasicGoblinButton/Damage.add_theme_color_override("font_color",Color("Yellow"))
				$BasicGoblinButton/Damage.add_theme_font_size_override("font_size", 17)
		"mini":
			if Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.count] > Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.count]:
				$MiniOrcButton/Count.text = "X"+str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.count]) + ">" + str(Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.count])
				$MiniOrcButton/Count.add_theme_color_override("font_color",Color("Yellow"))
			if Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.cost] > Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.cost]:
				$MiniOrcButton/Cost.text = str(int(Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.cost]))
			if Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.speed] > Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.speed]:
				$MiniOrcButton/Speed.text = str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.speed])+">"+str(Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.speed])
				$MiniOrcButton/Speed.add_theme_color_override("font_color",Color("Yellow"))
				$MiniOrcButton/Speed.add_theme_font_size_override("font_size", 17)
			if Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.maxhealth] > Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.maxhealth]:
				$MiniOrcButton/Health.text = str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.maxhealth])+">"+str(Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.maxhealth])
				$MiniOrcButton/Health.add_theme_color_override("font_color",Color("Yellow"))
				$MiniOrcButton/Health.add_theme_font_size_override("font_size", 17)
			if Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.damage] > Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.damage]:
				$MiniOrcButton/Damage.text = str(Gamestate.mini_orc[Gamestate.mini_orc_level][Gamestate.goblin_stat.damage])+">"+str(Gamestate.mini_orc[Gamestate.mini_orc_level+1][Gamestate.goblin_stat.damage])
				$MiniOrcButton/Damage.add_theme_color_override("font_color",Color("Yellow"))
				$MiniOrcButton/Damage.add_theme_font_size_override("font_size", 17)
		"archer":
			if Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.count] > Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.count]:
				$GoblinArcherButton/Count.text = "X"+str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.count]) + ">" + str(Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.count])
				$GoblinArcherButton/Count.add_theme_color_override("font_color",Color("Yellow"))
			if Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.cost] > Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.cost]:
				$GoblinArcherButton/Cost.text = str(int(Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.cost]))
			if Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.speed] > Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.speed]:
				$GoblinArcherButton/Speed.text = str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.speed])+">"+str(Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.speed])
				$GoblinArcherButton/Speed.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinArcherButton/Speed.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.maxhealth] > Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.maxhealth]:
				$GoblinArcherButton/Health.text = str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.maxhealth])+">"+str(Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.maxhealth])
				$GoblinArcherButton/Health.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinArcherButton/Health.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.damage] > Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.damage]:
				$GoblinArcherButton/Damage.text = str(Gamestate.goblin_archer[Gamestate.goblin_archer_level][Gamestate.goblin_stat.damage])+">"+str(Gamestate.goblin_archer[Gamestate.goblin_archer_level+1][Gamestate.goblin_stat.damage])
				$GoblinArcherButton/Damage.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinArcherButton/Damage.add_theme_font_size_override("font_size", 17)
		"swarm":
			if Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.count] > Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.count]:
				$GoblinSwarmButton/Count.text = "X"+str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.count]) + ">" + str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.count])
				$GoblinSwarmButton/Count.add_theme_color_override("font_color",Color("Yellow"))
			if Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.cost] > Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.cost]:
				$GoblinSwarmButton/Cost.text = str(int(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.cost]))
			if Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.speed] > Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.speed]:
				$GoblinSwarmButton/Speed.text = str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.speed])+">"+str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.speed])
				$GoblinSwarmButton/Speed.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinSwarmButton/Speed.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.maxhealth] > Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.maxhealth]:
				$GoblinSwarmButton/Health.text = str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.maxhealth])+">"+str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.maxhealth])
				$GoblinSwarmButton/Health.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinSwarmButton/Health.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.damage] > Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.damage]:
				$GoblinSwarmButton/Damage.text = str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level][Gamestate.goblin_stat.damage])+">"+str(Gamestate.goblin_swarm[Gamestate.goblin_swarm_level+1][Gamestate.goblin_stat.damage])
				$GoblinSwarmButton/Damage.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinSwarmButton/Damage.add_theme_font_size_override("font_size", 17)
		"flight":
			if Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.count] > Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.count]:
				$GoblinFlightButton/Count.text = "X"+str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.count]) + ">" + str(Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.count])
				$GoblinFlightButton/Count.add_theme_color_override("font_color",Color("Yellow"))
			if Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.cost] > Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.cost]:
				$GoblinFlightButton/Cost.text = str(int(Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.cost]))
			if Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.speed] > Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.speed]:
				$GoblinFlightButton/Speed.text = str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.speed])+">"+str(Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.speed])
				$GoblinFlightButton/Speed.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinFlightButton/Speed.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.maxhealth] > Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.maxhealth]:
				$GoblinFlightButton/Health.text = str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.maxhealth])+">"+str(Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.maxhealth])
				$GoblinFlightButton/Health.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinFlightButton/Health.add_theme_font_size_override("font_size", 17)
			if Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.damage] > Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.damage]:
				$GoblinFlightButton/Damage.text = str(Gamestate.goblin_flight[Gamestate.goblin_flight_level][Gamestate.goblin_stat.damage])+">"+str(Gamestate.goblin_flight[Gamestate.goblin_flight_level+1][Gamestate.goblin_stat.damage])
				$GoblinFlightButton/Damage.add_theme_color_override("font_color",Color("Yellow"))
				$GoblinFlightButton/Damage.add_theme_font_size_override("font_size", 17)
		"mega":
			if Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.count] > Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.count]:
				$MegaOrcButton/Count.text = "X"+str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.count]) + ">" + str(Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.count])
				$MegaOrcButton/Count.add_theme_color_override("font_color",Color("Yellow"))
			if Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.cost] > Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.cost]:
				$MegaOrcButton/Cost.text = str(int(Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.cost]))
			if Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.speed] > Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.speed]:
				$MegaOrcButton/Speed.text = str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.speed])+">"+str(Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.speed])
				$MegaOrcButton/Speed.add_theme_color_override("font_color",Color("Yellow"))
				$MegaOrcButton/Speed.add_theme_font_size_override("font_size", 17)
			if Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.maxhealth] > Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.maxhealth]:
				$MegaOrcButton/Health.text = str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.maxhealth])+">"+str(Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.maxhealth])
				$MegaOrcButton/Health.add_theme_color_override("font_color",Color("Yellow"))
				$MegaOrcButton/Health.add_theme_font_size_override("font_size", 17)
			if Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.damage] > Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.damage]:
				$MegaOrcButton/Damage.text = str(Gamestate.mega_orc[Gamestate.mega_orc_level][Gamestate.goblin_stat.damage])+">"+str(Gamestate.mega_orc[Gamestate.mega_orc_level+1][Gamestate.goblin_stat.damage])
				$MegaOrcButton/Damage.add_theme_color_override("font_color",Color("Yellow"))
				$MegaOrcButton/Damage.add_theme_font_size_override("font_size", 17)

func _on_mini_orc_upgrade_mouse_entered() -> void:
	mouse_mini = 1
	if Gamestate.mini_orc_level >= Gamestate.mini_orc_max_level-1:
		return
	mouse_in("mini")

func _on_mini_orc_upgrade_mouse_exited() -> void:
	mouse_mini = 0
	$MiniOrcButton/Count.add_theme_color_override("font_color",Color("Black"))
	$MiniOrcButton/Speed.add_theme_color_override("font_color",Color("#008200"))
	$MiniOrcButton/Speed.add_theme_font_size_override("font_size", 22)
	$MiniOrcButton/Health.add_theme_color_override("font_color",Color("#14a8fe"))
	$MiniOrcButton/Health.add_theme_font_size_override("font_size", 22)
	$MiniOrcButton/Damage.add_theme_color_override("font_color",Color("#f91b1b"))
	$MiniOrcButton/Damage.add_theme_font_size_override("font_size", 22)

func _on_goblin_archer_upgrade_mouse_entered() -> void:
	mouse_archer = 1
	if Gamestate.goblin_archer_level >= Gamestate.goblin_archer_max_level-1:
		return
	mouse_in("archer")

func _on_goblin_archer_upgrade_mouse_exited() -> void:
	mouse_archer = 0
	$GoblinArcherButton/Count.add_theme_color_override("font_color",Color("Black"))
	$GoblinArcherButton/Speed.add_theme_color_override("font_color",Color("#008200"))
	$GoblinArcherButton/Speed.add_theme_font_size_override("font_size", 22)
	$GoblinArcherButton/Health.add_theme_color_override("font_color",Color("#14a8fe"))
	$GoblinArcherButton/Health.add_theme_font_size_override("font_size", 22)
	$GoblinArcherButton/Damage.add_theme_color_override("font_color",Color("#f91b1b"))
	$GoblinArcherButton/Damage.add_theme_font_size_override("font_size", 22)

func _on_goblin_swarm_upgrade_mouse_entered() -> void:
	mouse_swarm = 1
	if Gamestate.goblin_swarm_level >= Gamestate.goblin_swarm_max_level-1:
		return
	mouse_in("swarm")

func _on_goblin_swarm_upgrade_mouse_exited() -> void:
	mouse_swarm = 0
	$GoblinSwarmButton/Count.add_theme_color_override("font_color",Color("Black"))
	$GoblinSwarmButton/Speed.add_theme_color_override("font_color",Color("#008200"))
	$GoblinSwarmButton/Speed.add_theme_font_size_override("font_size", 22)
	$GoblinSwarmButton/Health.add_theme_color_override("font_color",Color("#14a8fe"))
	$GoblinSwarmButton/Health.add_theme_font_size_override("font_size", 22)
	$GoblinSwarmButton/Damage.add_theme_color_override("font_color",Color("#f91b1b"))
	$GoblinSwarmButton/Damage.add_theme_font_size_override("font_size", 22)

func _on_goblin_flight_upgrade_mouse_entered() -> void:
	mouse_flight = 1
	if Gamestate.goblin_flight_level >= Gamestate.goblin_flight_max_level-1:
		return
	mouse_in("flight")

func _on_goblin_flight_upgrade_mouse_exited() -> void:
	mouse_flight = 0
	$GoblinFlightButton/Count.add_theme_color_override("font_color",Color("Black"))
	$GoblinFlightButton/Speed.add_theme_color_override("font_color",Color("#008200"))
	$GoblinFlightButton/Speed.add_theme_font_size_override("font_size", 22)
	$GoblinFlightButton/Health.add_theme_color_override("font_color",Color("#14a8fe"))
	$GoblinFlightButton/Health.add_theme_font_size_override("font_size", 22)
	$GoblinFlightButton/Damage.add_theme_color_override("font_color",Color("#f91b1b"))
	$GoblinFlightButton/Damage.add_theme_font_size_override("font_size", 22)

func _on_mega_orc_upgrade_mouse_entered() -> void:
	mouse_mega = 1
	if Gamestate.mega_orc_level >= Gamestate.mega_orc_max_level-1:
		return
	mouse_in("mega")

func _on_mega_orc_upgrade_mouse_exited() -> void:
	mouse_mega = 0
	$MegaOrcButton/Count.add_theme_color_override("font_color",Color("Black"))
	$MegaOrcButton/Speed.add_theme_color_override("font_color",Color("#008200"))
	$MegaOrcButton/Speed.add_theme_font_size_override("font_size", 22)
	$MegaOrcButton/Health.add_theme_color_override("font_color",Color("#14a8fe"))
	$MegaOrcButton/Health.add_theme_font_size_override("font_size", 22)
	$MegaOrcButton/Damage.add_theme_color_override("font_color",Color("#f91b1b"))
	$MegaOrcButton/Damage.add_theme_font_size_override("font_size", 22)

func _on_power_money_pressed() -> void:
	if power_money_ready:
		power_money_ready = false
		add_money(total_income*Gamestate.power_money_mult)
		$PowerMoney/PowerMoneyTimer.start()

func _on_power_money_timer_timeout() -> void:
	power_money_ready = true

func _on_power_freeze_pressed() -> void:
	if power_freeze_ready:
		power_freeze_ready = false
		Gamestate.freeze_active = true
		$PowerFreeze/PowerFreezeTimerActive.start()
		$PowerFreeze/PowerFreezeTimer.start()

func _on_power_freeze_timer_timeout() -> void:
	power_freeze_ready = true

func _on_power_freeze_timer_active_timeout() -> void:
	Gamestate.freeze_active = false

func _on_play_pressed() -> void:
	get_tree().paused = false
	$ChallengeMenu.hide()
