extends Node2D

var num_stars = 0
# update UI elements
func _ready() -> void:
	num_stars = 0
	for i in range(Gamestate.levelstars.size()):
		num_stars += Gamestate.levelstars[i]
	#remove stars for upgrades
	for i in range(Gamestate.upgrades.size()):
		for j in range(Gamestate.upgrades[i].size()):
			num_stars -= Gamestate.upgrades[i][j]
	
	if Gamestate.test:
		num_stars += 0
	$Money.text = "*"+str(int(num_stars))+"/30 stars"
	
	for i in range(6):
		if Gamestate.upgrades[Gamestate.upgrade_stat.money][i] == 1:
			get_node("MoneyUpgrades/Money"+str(i+1)).text = "X"
		else:
			get_node("MoneyUpgrades/Money"+str(i+1)).text = str(i+1)
	for i in range(6):
		if Gamestate.upgrades[Gamestate.upgrade_stat.tower][i] == 1:
			get_node("TowerUpgrades/Tower"+str(i+1)).text = "X"
		else:
			get_node("TowerUpgrades/Tower"+str(i+1)).text = str(i+1)
	for i in range(6):
		if Gamestate.upgrades[Gamestate.upgrade_stat.power][i] == 1:
			get_node("PowerUpgrades/Power"+str(i+1)).text = "X"
		else:
			get_node("PowerUpgrades/Power"+str(i+1)).text = str(i+1)
	for i in range(3):
		if Gamestate.upgrades[Gamestate.upgrade_stat.basic][i] == 1:
			get_node("BasicUpgrades/Basic"+str(i+1)).text = "X"
		else:
			get_node("BasicUpgrades/Basic"+str(i+1)).text = str(i+1)
	for i in range(3):
		if Gamestate.upgrades[Gamestate.upgrade_stat.mini][i] == 1:
			get_node("MiniUpgrades/Mini"+str(i+1)).text = "X"
		else:
			get_node("MiniUpgrades/Mini"+str(i+1)).text = str(i+1)
	for i in range(3):
		if Gamestate.upgrades[Gamestate.upgrade_stat.arch][i] == 1:
			get_node("ArcherUpgrades/Archer"+str(i+1)).text = "X"
		else:
			get_node("ArcherUpgrades/Archer"+str(i+1)).text = str(i+1)
	for i in range(3):
		if Gamestate.upgrades[Gamestate.upgrade_stat.swarm][i] == 1:
			get_node("SwarmUpgrades/Swarm"+str(i+1)).text = "X"
		else:
			get_node("SwarmUpgrades/Swarm"+str(i+1)).text = str(i+1)
	for i in range(3):
		if Gamestate.upgrades[Gamestate.upgrade_stat.flight][i] == 1:
			get_node("FlightUpgrades/Flight"+str(i+1)).text = "X"
		else:
			get_node("FlightUpgrades/Flight"+str(i+1)).text = str(i+1)
	for i in range(3):
		if Gamestate.upgrades[Gamestate.upgrade_stat.mega][i] == 1:
			get_node("MegaUpgrades/Mega"+str(i+1)).text = "X"
		else:
			get_node("MegaUpgrades/Mega"+str(i+1)).text = str(i+1)

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("exit"):
		_on_close_pressed()

func _on_close_pressed() -> void:
	Loader.load_world_map()

func _on_reset_pressed() -> void:
	for i in range(Gamestate.upgrades.size()):
		for j in range(Gamestate.upgrades[i].size()):
			Gamestate.upgrades[i][j] = 0
	_ready()

func _on_basic_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.basic][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.basic][0] = 1
		num_stars -= 1
		_ready()

func _on_basic_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.basic][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.basic][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.basic][1] = 1
		num_stars -= 1
		_ready()

func _on_basic_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.basic][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.basic][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.basic][2] = 1
		num_stars -= 1
		_ready()

func _on_swarm_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.swarm][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.swarm][0] = 1
		num_stars -= 1
		_ready()

func _on_swarm_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.swarm][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.swarm][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.swarm][1] = 1
		num_stars -= 1
		_ready()

func _on_swarm_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.swarm][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.swarm][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.swarm][2] = 1
		num_stars -= 1
		_ready()

func _on_flight_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.flight][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.flight][0] = 1
		num_stars -= 1
		_ready()

func _on_flight_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.flight][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.flight][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.flight][1] = 1
		num_stars -= 1
		_ready()

func _on_flight_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.flight][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.flight][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.flight][2] = 1
		num_stars -= 1
		_ready()

func _on_mini_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.mini][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.mini][0] = 1
		num_stars -= 1
		_ready()

func _on_mini_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.mini][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.mini][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.mini][1] = 1
		num_stars -= 1
		_ready()

func _on_mini_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.mini][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.mini][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.mini][2] = 1
		num_stars -= 1
		_ready()

func _on_mega_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.mega][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.mega][0] = 1
		num_stars -= 1
		_ready()

func _on_mega_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.mega][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.mega][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.mega][1] = 1
		num_stars -= 1
		_ready()

func _on_mega_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.mega][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.mega][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.mega][2] = 1
		num_stars -= 1
		_ready()

func _on_archer_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.arch][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.arch][0] = 1
		num_stars -= 1
		_ready()

func _on_archer_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.arch][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.arch][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.arch][1] = 1
		num_stars -= 1
		_ready()

func _on_archer_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.arch][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.arch][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.arch][2] = 1
		num_stars -= 1
		_ready()

func _on_money_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.money][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.money][0] = 1
		num_stars -= 1
		_ready()

func _on_money_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.money][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.money][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.money][1] = 1
		num_stars -= 1
		_ready()

func _on_money_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.money][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.money][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.money][2] = 1
		num_stars -= 1
		_ready()

func _on_money_4_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.money][3] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.money][2] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.money][3] = 1
		num_stars -= 1
		_ready()

func _on_money_5_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.money][4] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.money][3] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.money][4] = 1
		num_stars -= 1
		_ready()

func _on_money_6_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.money][5] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.money][4] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.money][5] = 1
		num_stars -= 1
		_ready()

func _on_tower_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.tower][0] = 1
		num_stars -= 1
		_ready()

func _on_tower_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.tower][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.tower][1] = 1
		num_stars -= 1
		_ready()

func _on_tower_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.tower][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.tower][2] = 1
		num_stars -= 1
		_ready()

func _on_tower_4_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][3] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.tower][2] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.tower][3] = 1
		num_stars -= 1
		_ready()

func _on_tower_5_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][4] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.tower][3] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.tower][4] = 1
		num_stars -= 1
		_ready()

func _on_tower_6_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.tower][5] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.tower][4] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.tower][5] = 1
		num_stars -= 1
		_ready()

func _on_power_1_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.power][0] == 0 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.power][0] = 1
		num_stars -= 1
		_ready()

func _on_power_2_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.power][1] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.power][0] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.power][1] = 1
		num_stars -= 1
		_ready()

func _on_power_3_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.power][2] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.power][1] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.power][2] = 1
		num_stars -= 1
		_ready()

func _on_power_4_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.power][3] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.power][2] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.power][3] = 1
		num_stars -= 1
		_ready()

func _on_power_5_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.power][4] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.power][3] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.power][4] = 1
		num_stars -= 1
		_ready()

func _on_power_6_pressed() -> void:
	if Gamestate.upgrades[Gamestate.upgrade_stat.power][5] == 0 and Gamestate.upgrades[Gamestate.upgrade_stat.power][4] == 1 and num_stars > 0:
		Gamestate.upgrades[Gamestate.upgrade_stat.power][5] = 1
		num_stars -= 1
		_ready()


func _on_money_1_mouse_entered() -> void:
	$UpgradeText.text = "Gain income faster\n5s -> 4.5s"

func _on_money_2_mouse_entered() -> void:
	$UpgradeText.text = "Starting Money\n+0 -> +25"

func _on_money_3_mouse_entered() -> void:
	$UpgradeText.text = "Troops are 5% cheaper"

func _on_money_4_mouse_entered() -> void:
	$UpgradeText.text = "Troop upgrades give a small amount of income instead of 0"

func _on_money_5_mouse_entered() -> void:
	$UpgradeText.text = "Starting Money\n+25 -> +50"

func _on_money_6_mouse_entered() -> void:
	$UpgradeText.text = "Troops are 10% cheaper"

func _on_tower_1_mouse_entered() -> void:
	$UpgradeText.text = "Slightly longer period between tower upgrades"

func _on_tower_2_mouse_entered() -> void:
	$UpgradeText.text = "Slower regen for Walls"

func _on_tower_3_mouse_entered() -> void:
	$UpgradeText.text = "Castle has 50% health"

func _on_tower_4_mouse_entered() -> void:
	$UpgradeText.text = "Even longer period between tower upgrades"

func _on_tower_5_mouse_entered() -> void:
	$UpgradeText.text = "Basic towers shoot at half speed"

func _on_tower_6_mouse_entered() -> void:
	$UpgradeText.text = "Plasma tower can't see air troops"

func _on_power_1_mouse_entered() -> void:
	$UpgradeText.text = "Money powerup delay shortened\n30s -> 25s"

func _on_power_2_mouse_entered() -> void:
	$UpgradeText.text = "Ice powerup delay shortened\n70s -> 60s"

func _on_power_3_mouse_entered() -> void:
	$UpgradeText.text = "Money powerup gives a mult on your income\n1x -> 1.25x"

func _on_power_4_mouse_entered() -> void:
	$UpgradeText.text = "Ice powerup duration increased\n5s->7s"

func _on_power_5_mouse_entered() -> void:
	$UpgradeText.text = "Money powerup delay shortened\n25s -> 20s\n&\nMoney powerup gives a larger mult on your income\n1.25x->1.5x"

func _on_power_6_mouse_entered() -> void:
	$UpgradeText.text = "Shorter Ice delay\n60s -> 55s\n&\nIce Duration increased\n7s->10s"

func _on_basic_1_mouse_entered() -> void:
	$UpgradeText.text = "+1 Damage at all levels"

func _on_basic_2_mouse_entered() -> void:
	$UpgradeText.text = "Gives a small amount of income when a goblin is killed"

func _on_basic_3_mouse_entered() -> void:
	$UpgradeText.text = "+1 Number of goblins spawned"

func _on_swarm_1_mouse_entered() -> void:
	$UpgradeText.text = "+1 Damage at all levels"

func _on_swarm_2_mouse_entered() -> void:
	$UpgradeText.text = "+1 Number of baby goblins spawned"

func _on_swarm_3_mouse_entered() -> void:
	$UpgradeText.text = "+1 Health\n&\n+1 Speed\n At all levels"

func _on_flight_1_mouse_entered() -> void:
	$UpgradeText.text = "x1.2 Health at all levels"

func _on_flight_2_mouse_entered() -> void:
	$UpgradeText.text = "x1.2 Damage at all levels"

func _on_flight_3_mouse_entered() -> void:
	$UpgradeText.text = "Increased Range at all levels"

func _on_mini_1_mouse_entered() -> void:
	$UpgradeText.text = "+5 Health at all levels"

func _on_mini_2_mouse_entered() -> void:
	$UpgradeText.text = "+1 Damage at all levels"

func _on_mini_3_mouse_entered() -> void:
	$UpgradeText.text = "Gains Taunt\nIf unit with Taunt is in range of a tower the tower will target that unit first"

func _on_mega_1_mouse_entered() -> void:
	$UpgradeText.text = "x1.5 Health at all levels"

func _on_mega_2_mouse_entered() -> void:
	$UpgradeText.text = "10% Cost reduction of buying and upgrading"

func _on_mega_3_mouse_entered() -> void:
	$UpgradeText.text = "2x Health\n&\n+2 Speed\nat all levels"

func _on_archer_1_mouse_entered() -> void:
	$UpgradeText.text = "+2 Health at all levels"

func _on_archer_2_mouse_entered() -> void:
	$UpgradeText.text = "+2 Speed at all levels"

func _on_archer_3_mouse_entered() -> void:
	$UpgradeText.text = "x2 Damage at all levels"
