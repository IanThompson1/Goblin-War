extends Node2D

var BasicGoblinScene = preload("res://Goblins/goblin_basic.tscn")
var floating_text_scene = preload("res://artfont/floating_text.tscn")

var this_level = Gamestate.current_level
var total_money: int = 100
var basic_ready = 1
var income_ready = [1,1,1,1]
var total_income: int = 20
var money_spent: int = 0
var upgrades: int = 0
var tutorial: int = 0

func _ready() -> void:
	get_tree().paused = false
	$GameTimer.wait_time = Gamestate.game_length
	$GameTimer.start()
	$MoneyTimer.wait_time = Gamestate.gold_length
	$MoneyTimer.start()
	Gamestate.upgrades_changed()
	Gamestate.goblin_basic_level = 0
	this_level = 0#Gamestate.current_level
	basic_ready = 1
	total_money = Gamestate.starting_money[this_level]
	money_spent = 0
	upgrades = 0
	
	if this_level == 1:
		$TowerCastle.shoot = false
		$TowerCastle._ready()
	$GameTimer.wait_time = Gamestate.game_length
	$GameTimer.start()
	$BasicGoblinButton/BasicGoblinTimer.wait_time = Gamestate.goblin_basic_delay
	$Income/IncomeTimer.wait_time = Gamestate.income_period
	for i in range(1, 5):#income delay times
		get_node("Income"+str(i)+"/Timer").wait_time = Gamestate.income_delay[i-1]
		
		get_node("Income"+str(i)+"/Timer").start()
	$BasicGoblinButton/BasicGoblinTimer.start()
	basic_ready = 0
	income_ready = [0,0,0,0]
	reset_ui()
	Tutorial_start()

func reset_ui() -> void:
	print(tutorial)
	$MoneyProgressBar.value = ((Gamestate.gold_length-$MoneyTimer.time_left)/Gamestate.gold_length) * 83 + 7
	$GameTimeProgressBar.value = ((Gamestate.game_length-$GameTimer.time_left)/Gamestate.game_length) * 251 + 9
	#$MoneyProgressBar.value = (money_spent/Gamestate.max_money_spent[0]) * 83 + 7
	$BasicGoblinButton/TimerProgressBar.value = ($BasicGoblinButton/BasicGoblinTimer.time_left/Gamestate.goblin_basic_delay) * 100
	for i in range(1, 5):#income delay times
		get_node("Income"+str(i)+"/TextureProgressBar").value = (get_node("Income"+str(i)+"/Timer").time_left/Gamestate.income_delay[i-1]) * 100
	$Money.text = "$"+str(total_money)
	$Income.text = "^"+str(total_income)+"("+str(int(Gamestate.income_period)-int($Income/IncomeTimer.time_left))+")"
	$Night.self_modulate.a = float($GameTimer.time_left/Gamestate.game_length)
	if Gamestate.goblin_basic_level == Gamestate.goblin_basic_max_level-1:
		$BasicGoblinButton/BasicGoblinUpgrade.text = "MAX"
	else:
		$BasicGoblinButton/BasicGoblinUpgrade.text = "UPGRADE("+str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.upgrade_cost])+")"
	$BasicGoblinButton/Count.text = "X"+ str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.count])
	$BasicGoblinButton/Cost.text = str(int(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost]))
	$BasicGoblinButton/Speed.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.speed])
	$BasicGoblinButton/Health.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.maxhealth])
	$BasicGoblinButton/Damage.text = str(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.damage])
	
	if (Gamestate.gold_length-$MoneyTimer.time_left) >= (upgrades+1)*floor(Gamestate.gold_length/10):
		upgrades += 1
		if upgrades == 5:
			upgrade_towers(0)
		for i in range(1, 11):
			if upgrades >= i:
				get_node("MoneyProgressBar/UpgradeSymbol"+str(i)).texture = load("res://art/tower_upgraded.png")
			else:
				get_node("MoneyProgressBar/UpgradeSymbol"+str(i)).texture = load("res://art/tower_upgrade.png")

func upgrade_towers(level: int) -> void:
	var towers = get_tree().get_nodes_in_group("tower")
	for i in range(towers.size()):
		towers[i].upgrade()

func _process(delta: float) -> void:
	pass

func _on_basic_goblin_button_pressed() -> void:
	if basic_ready == 1 and total_money >= Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost]:
		basic_ready = 0
		add_money(-Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.cost])
		$BasicGoblinButton/BasicGoblinTimer.start()
		for i in range(Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.count]):
			var goblin = BasicGoblinScene.instantiate()
			var follow = PathFollow2D.new()
			$Path.add_child(follow)
			follow.progress = 0.0
			follow.add_child(goblin)
			# Tell goblin which PathFollow2D controls it
			goblin.path_follow = follow
			# Spawn next goblin later
			await get_tree().create_timer(1).timeout
		if tutorial == 6:
			tutorial7()

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		if $PauseMenu.is_visible_in_tree():
			_on_close_pressed()
		else:
			_on_pause_pressed()

func _on_pause_pressed() -> void:
	$PauseMenu.show()

func _on_close_pressed() -> void:
	$PauseMenu.hide()

func _on_retry_pressed() -> void:
	Loader.load_level(this_level)

func _on_level_selection_pressed() -> void:
	Loader.load_world_map()

func _on_next_pressed() -> void:
	Loader.load_level(this_level+1)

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

func _on_basic_goblin_timer_timeout() -> void:
	basic_ready = 1

func _on_game_timer_timeout() -> void:
	print("you lose")

func _on_income_timer_timeout() -> void:
	add_money(total_income)

func _on_u_iupdate_timeout() -> void:
	reset_ui()

func _on_income_1_pressed() -> void:
	if total_money >= 50 and income_ready[0]:
		add_money(-50)
		total_income += 5
		$Income1/Timer.start()
		income_ready[0] = 0
		if tutorial == 4:
			tutorial5()
func _on_income1_timer_timeout() -> void:
	income_ready[0] = 1

func _on_income_2_pressed() -> void:
	if total_money >= 100 and income_ready[1]:
		add_money(-100)
		total_income += 12
		$Income2/Timer.start()
		income_ready[1] = 0
func _on_income2_timer_timeout() -> void:
	income_ready[1] = 1

func _on_income_3_pressed() -> void:
	if total_money >= 200 and income_ready[2]:
		add_money(-200)
		total_income += 30
		$Income3/Timer.start()
		income_ready[2] = 0
func _on_income3_timer_timeout() -> void:
	income_ready[2] = 1

func _on_income_4_pressed() -> void:
	if total_money >= 500 and income_ready[3]:
		add_money(-500)
		total_income += 80
		$Income4/Timer.start()
		income_ready[3] = 0
func _on_income4_timer_timeout() -> void:
	income_ready[3] = 1

func you_win() -> void:
	print("you win")
	#$GameTimer.stop()
	# show win screen

func add_money(amount):
	total_money += amount
	reset_ui()

	# Create floating text near money label
	var text = floating_text_scene.instantiate()
	var money_label = $Money

	# Spawn position slightly above label
	text.global_position = money_label.get_global_position() + Vector2(60, -30)
	if amount > 0:
		text.setup("+" + str(amount), Color("#ebdd00"))
	else:
		text.setup("" + str(amount), Color("#ebdd00"))
		money_spent -= amount
	get_tree().current_scene.add_child(text)
	if amount == Gamestate.tower_basic_gold and tutorial == 7:
		tutorial8()
	if amount == Gamestate.tower_wall_gold and tutorial == 11:
		tutorial12()

func _on_basic_goblin_upgrade_pressed() -> void:
	if total_money >= Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.upgrade_cost] and Gamestate.goblin_basic_level < Gamestate.goblin_basic_max_level-1:
		add_money(-Gamestate.goblin_basic[Gamestate.goblin_basic_level][Gamestate.goblin_stat.upgrade_cost])
		Gamestate.goblin_basic_level += 1
		if tutorial == 10:
			tutorial11()

func Tutorial_start() -> void:
	tutorial = 1
	$Tutorial1.show()

func tutorial2() -> void:
	tutorial = 2
	$Tutorial1.hide()
	$Tutorial2.show()
	$Money.z_index = 1
	$MoneySprite.z_index = 1

func tutorial3() -> void:
	tutorial = 3
	$Tutorial2.hide()
	$Tutorial3.show()
	$Money.z_index = 0
	$MoneySprite.z_index = 0
	$Income.z_index = 1
	$IncomeSprite.z_index = 1

func tutorial4() -> void:
	tutorial = 4
	$Income1.disabled = false
	$Tutorial3.hide()
	$Tutorial4.show()
	$Income.z_index = 0
	$IncomeSprite.z_index = 0
	$BasicGoblinButton.show()
	$BasicGoblinButton.z_index = 1

func tutorial5() -> void:
	tutorial = 5
	$Income1.disabled = true
	$Tutorial4.hide()
	$Tutorial5.show()
	$Income1.z_index = 0
	$Income2.z_index = 0
	$Income3.z_index = 0
	$Income4.z_index = 0
	$MoneyProgressBar.show()
	$MoneyProgressBar.z_index = 1

func tutorial6() -> void:
	tutorial = 6
	$Tutorial5.hide()
	$Tutorial6.show()
	$MoneyProgressBar.z_index = 0
	$BasicGoblinButton.show()
	$BasicGoblinButton.z_index = 1
	$BasicGoblinButton.disabled = false

func tutorial7() -> void:
	tutorial = 7
	$Tutorial6.hide()
	$Tutorial7.show()
	$TowerBasic1.z_index = 1
	$TowerBasic2.z_index = 1

func tutorial8() -> void:
	tutorial = 8
	$Tutorial7.hide()
	$Tutorial8.show()
	$BasicGoblinButton.disabled = true

func tutorial9() -> void:
	tutorial = 9
	$Tutorial8.hide()
	$Tutorial9.show()
	$TowerBasic2.z_index = 0
	$TowerWall.z_index = 1

func tutorial10() -> void:
	tutorial = 10
	$Tutorial9.hide()
	$Tutorial10.show()
	$TowerWall.z_index = 0
	$BasicGoblinButton/BasicGoblinUpgrade.show()

func tutorial11() -> void:
	tutorial = 11
	$Tutorial10.hide()
	$Tutorial11.show()
	$BasicGoblinButton/BasicGoblinUpgrade.disabled = true
	$BasicGoblinButton.disabled = false

func tutorial12() -> void:
	tutorial = 12
	$Tutorial11.hide()
	$Tutorial12.show()
	$TowerCastle.z_index = 1

func tutorial13() -> void:
	tutorial = 13
	$Tutorial12.hide()
	$Tutorial13.show()
	$GameTimeProgressBar.show()
	$GameTimeProgressBar.z_index = 1

func tutorial14() -> void:
	tutorial = 14
	$Tutorial13.hide()
	$Tutorial14.show()

func tutorial15() -> void:
	Loader.load_world_map()
