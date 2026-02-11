extends Node
#next steps:
#add music/sounds

var levelstars = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
var upgrades = [[0,0,0,0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0,0,0,0],
				[0,0,0,0,0,0]]
var num_levels = 24
var current_level = 0
var highest_level = 1

var game_length: Array = [200, 220, 240, 260, 280, 300, 320, 340, 360, 380, 400]
var gold_length: float = 300.0
var max_money_spent: Array = [7000.0, 7000.0, 7000.0, 7000.0, 7000.0, 7000.0, 7000.0, 7000.0, 7000.0, 7000.0, 7000.0]
var starting_money: Array = [500, 100, 80, 80, 80, 60, 60, 60, 60, 50, 50]
var income_period: float = 5.0
var initial_income: float = 15
var income_delay: Array = [6, 12, 23, 54]
var income_cost: Array = [50, 100, 200, 500]
var income_gain: Array = [2, 5, 12, 35]

var power_money_delay = 30.0
var power_money_mult = 1
var power_freeze_delay = 70.0
var power_freeze_active = 5.0
var freeze_active: bool = false
var test = 0

func _ready() -> void:
	if test:
		highest_level = 24
		levelstars = [2,2,2,2,2,2,2,2,2,2,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
		DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)
		save_game()
	else:
		load_game()
	var window_size = get_viewport().get_visible_rect().size

func upgrades_changed() -> void:
	#money
	var add_money = 0
	if upgrades[upgrade_stat.money][0]:
		income_period = 4.5
	if upgrades[upgrade_stat.money][1]:
		add_money = 25
	if upgrades[upgrade_stat.money][2]:
		cost_mult = .25*.95
	if upgrades[upgrade_stat.money][4]:
		add_money = 50
	if upgrades[upgrade_stat.money][5]:
		cost_mult = .25*.90
	starting_money = [500+add_money, 100+add_money, 80+add_money, 80+add_money, 80+add_money, 60+add_money, 60+add_money, 60+add_money, 50+add_money, 50+add_money, 40+add_money]
	#troops
	goblin_basic = [[1+upgrades[upgrade_stat.basic][2], 80*cost_mult, 3, 3, 2+upgrades[upgrade_stat.basic][0], 40*upgrade_cost_mult+upgrade_cost_dif],
					[1+upgrades[upgrade_stat.basic][2], 80*cost_mult, 3, 4, 3+upgrades[upgrade_stat.basic][0], 40*upgrade_cost_mult+upgrade_cost_dif],
					[2+upgrades[upgrade_stat.basic][2], 80*cost_mult, 3, 5, 3+upgrades[upgrade_stat.basic][0], 50*upgrade_cost_mult+upgrade_cost_dif],
					[2+upgrades[upgrade_stat.basic][2], 80*cost_mult, 4, 6, 4+upgrades[upgrade_stat.basic][0], 50*upgrade_cost_mult+upgrade_cost_dif],
					[3+upgrades[upgrade_stat.basic][2], 80*cost_mult, 4, 7, 4+upgrades[upgrade_stat.basic][0], 60*upgrade_cost_mult+upgrade_cost_dif],
					[3+upgrades[upgrade_stat.basic][2], 80*cost_mult, 5, 8, 5+upgrades[upgrade_stat.basic][0], 60*upgrade_cost_mult+upgrade_cost_dif],
					[4+upgrades[upgrade_stat.basic][2], 80*cost_mult, 5, 9, 5+upgrades[upgrade_stat.basic][0], 70*upgrade_cost_mult+upgrade_cost_dif],
					[4+upgrades[upgrade_stat.basic][2], 80*cost_mult, 6, 10, 6+upgrades[upgrade_stat.basic][0], 70*upgrade_cost_mult+upgrade_cost_dif],
					[5+upgrades[upgrade_stat.basic][2], 80*cost_mult, 6, 11, 6+upgrades[upgrade_stat.basic][0], 80*upgrade_cost_mult+upgrade_cost_dif],
					[5+upgrades[upgrade_stat.basic][2], 80*cost_mult, 6, 12, 7+upgrades[upgrade_stat.basic][0], 80*upgrade_cost_mult+upgrade_cost_dif]]
	var mini_health = 0
	if upgrades[upgrade_stat.mini][0]:
		mini_health = 5
	mini_orc = [[1, 100*cost_mult, 1, 10+mini_health, 2+upgrades[upgrade_stat.mini][1], 45*upgrade_cost_mult+upgrade_cost_dif],
				[1, 100*cost_mult, 1, 13+mini_health, 2+upgrades[upgrade_stat.mini][1], 45*upgrade_cost_mult+upgrade_cost_dif],
				[1, 100*cost_mult, 1, 16+mini_health, 3+upgrades[upgrade_stat.mini][1], 45*upgrade_cost_mult+upgrade_cost_dif],
				[1, 100*cost_mult, 1, 19+mini_health, 3+upgrades[upgrade_stat.mini][1], 45*upgrade_cost_mult+upgrade_cost_dif],
				[1, 100*cost_mult, 1, 22+mini_health, 4+upgrades[upgrade_stat.mini][1], 45*upgrade_cost_mult+upgrade_cost_dif],
				[2, 100*cost_mult, 1, 22+mini_health, 4+upgrades[upgrade_stat.mini][1], 60*upgrade_cost_mult+upgrade_cost_dif],
				[2, 100*cost_mult, 1, 25+mini_health, 4+upgrades[upgrade_stat.mini][1], 60*upgrade_cost_mult+upgrade_cost_dif],
				[2, 100*cost_mult, 1, 28+mini_health, 5+upgrades[upgrade_stat.mini][1], 60*upgrade_cost_mult+upgrade_cost_dif],
				[2, 100*cost_mult, 1, 31+mini_health, 5+upgrades[upgrade_stat.mini][1], 60*upgrade_cost_mult+upgrade_cost_dif],
				[2, 100*cost_mult, 1, 34+mini_health, 5+upgrades[upgrade_stat.mini][1], 60*upgrade_cost_mult+upgrade_cost_dif]]
	var arch_health = upgrades[upgrade_stat.arch][0]*2
	var arch_speed = upgrades[upgrade_stat.arch][1]*2
	var arch_damage = upgrades[upgrade_stat.arch][2]+1
	goblin_archer =[[1, 120*cost_mult, 3+arch_speed, 2+arch_health, 4*arch_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[1, 120*cost_mult, 3+arch_speed, 3+arch_health, 5*arch_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[1, 120*cost_mult, 3+arch_speed, 5+arch_health, 6*arch_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[2, 120*cost_mult, 3+arch_speed, 6+arch_health, 6*arch_damage, 60*upgrade_cost_mult+upgrade_cost_dif],
					[2, 120*cost_mult, 3+arch_speed, 7+arch_health, 7*arch_damage, 60*upgrade_cost_mult+upgrade_cost_dif],
					[2, 120*cost_mult, 3+arch_speed, 9+arch_health, 8*arch_damage, 60*upgrade_cost_mult+upgrade_cost_dif],
					[3, 120*cost_mult, 3+arch_speed, 10+arch_health, 8*arch_damage, 70*upgrade_cost_mult+upgrade_cost_dif],
					[3, 120*cost_mult, 3+arch_speed, 11+arch_health, 9*arch_damage, 70*upgrade_cost_mult+upgrade_cost_dif],
					[3, 120*cost_mult, 3+arch_speed, 13+arch_health, 10*arch_damage, 70*upgrade_cost_mult+upgrade_cost_dif],
					[4, 120*cost_mult, 3+arch_speed, 15+arch_health, 10*arch_damage, 80*upgrade_cost_mult+upgrade_cost_dif]]
	var swarm_damage = upgrades[upgrade_stat.swarm][0]
	var swarm_count = upgrades[upgrade_stat.swarm][1]+1
	var swarm_health_speed = upgrades[upgrade_stat.swarm][2]
	goblin_swarm = [[3+swarm_count, 120*cost_mult, 4+swarm_health_speed, 2+swarm_health_speed, 1+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[4+swarm_count, 120*cost_mult, 4+swarm_health_speed, 2+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[5+swarm_count, 120*cost_mult, 4+swarm_health_speed, 2+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[6+swarm_count, 120*cost_mult, 4+swarm_health_speed, 3+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[7+swarm_count, 120*cost_mult, 4+swarm_health_speed, 3+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[8+swarm_count, 120*cost_mult, 5+swarm_health_speed, 3+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[10+swarm_count, 120*cost_mult, 5+swarm_health_speed, 4+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[12+swarm_count, 120*cost_mult, 5+swarm_health_speed, 4+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[14+swarm_count, 120*cost_mult, 5+swarm_health_speed, 4+swarm_health_speed, 2+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif],
					[16+swarm_count, 120*cost_mult, 6+swarm_health_speed, 5+swarm_health_speed, 3+swarm_damage, 50*upgrade_cost_mult+upgrade_cost_dif]]
	var fly_health = upgrades[upgrade_stat.flight][0]*.2+1
	var fly_damage = upgrades[upgrade_stat.flight][1]*.2+1
	goblin_flight =[[1, 200*cost_mult, 2, int(ceil(5*fly_health)), int(ceil(5*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 2, int(ceil(7*fly_health)), int(ceil(7*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 3, int(ceil(10*fly_health)), int(ceil(9*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 3, int(ceil(14*fly_health)), int(ceil(11*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 4, int(ceil(19*fly_health)), int(ceil(13*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 4, int(ceil(25*fly_health)), int(ceil(15*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 5, int(ceil(32*fly_health)), int(ceil(17*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 5, int(ceil(40*fly_health)), int(ceil(19*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 6, int(ceil(50*fly_health)), int(ceil(21*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif],
					[1, 200*cost_mult, 6, int(ceil(60*fly_health)), int(ceil(23*fly_damage)), 70*upgrade_cost_mult+upgrade_cost_dif]]
	var mega_health = upgrades[upgrade_stat.mega][0]*.5+1
	var mega_cost = upgrades[upgrade_stat.mega][1]*-0.1+1
	var mega_speed = upgrades[upgrade_stat.mega][2]*2
	if upgrades[upgrade_stat.mega][2]:
		mega_health = 2
	mega_orc = [[1, 400*cost_mult*mega_cost, -5, 100*mega_health, 8, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -5, 120*mega_health, 9, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -4, 140*mega_health, 10, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -4, 160*mega_health, 12, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -3, 180*mega_health, 14, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -3, 200*mega_health, 16, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -2, 220*mega_health, 18, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -2, 240*mega_health, 20, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[1, 400*cost_mult*mega_cost, -1, 260*mega_health, 22, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost],
				[2, 400*cost_mult*mega_cost, -1, 280*mega_health, 25, (80*upgrade_cost_mult+upgrade_cost_dif)*mega_cost]]
	#towers
	if upgrades[upgrade_stat.tower][0]:
		gold_length = 340.0
	var castle_health = 1
	if upgrades[upgrade_stat.tower][2]:
		castle_health = .5
	if upgrades[upgrade_stat.tower][3]:
		gold_length = 380.0
	var reload_basic = 1
	if upgrades[upgrade_stat.tower][4]:
		reload_basic = 2
	tower_castle = [[10*2*castle_health, 1.0, .65, 1.3], 
					[15*2*castle_health, 1.5, .6, 1.3],
					[20*2*castle_health, 2.0, .55, 1.3],
					[25*2*castle_health, 2.5, .5, 1.3],
					[30*2*castle_health, 3.5, .45, 1.3],
					[35*2*castle_health, 4.5, .4, 1.3],
					[40*2*castle_health, 5.5, .35, 1.3],
					[45*2*castle_health, 7.0, .3, 1.3],
					[50*2*castle_health, 8.5, .25, 1.3],
					[55*2*castle_health, 10.0, .2, 1.3]]
	tower_basic =  [[10, 1.0, .9*reload_basic, 1.0], 
					[15, 1.2, .9*reload_basic, 1.0],
					[20, 1.4, .8*reload_basic, 1.0],
					[25, 1.7, .8*reload_basic, 1.0],
					[30, 2.0, .7*reload_basic, 1.0],
					[35, 2.4, .7*reload_basic, 1.0],
					[40, 2.8, .6*reload_basic, 1.0],
					[45, 3.3, .6*reload_basic, 1.0],
					[50, 3.8, .5*reload_basic, 1.0],
					[55, 4.3, .5*reload_basic, 1.0]]

	#powers
	if upgrades[upgrade_stat.power][0]:
		power_money_delay = 25
	if upgrades[upgrade_stat.power][1]:
		power_freeze_delay = 60
	if upgrades[upgrade_stat.power][2]:
		power_money_mult = 1.25
	if upgrades[upgrade_stat.power][3]:
		power_freeze_active = 7
	if upgrades[upgrade_stat.power][4]:
		power_money_delay = 20
		power_money_mult = 1.5
	if upgrades[upgrade_stat.power][5]:
		power_freeze_active = 10
		power_freeze_delay = 55

enum upgrade_stat{
	money, 
	basic, 
	mini, 
	arch, 
	swarm, 
	flight, 
	mega, 
	tower, 
	power
}
enum goblin_stat{
	count,
	cost,
	speed,
	maxhealth,
	damage,
	upgrade_cost
}
enum tower_stat{
	maxhealth,
	damage,
	reload,
	range
}
# to get values, 2d array is [level, stat] so level 2 damage is 
# goblin_basic[goblin_stat.level][goblin_stat.damage]
# count, cost, speed, maxhealth, damage, upgrade_cost
var cost_mult = 0.25
var upgrade_cost_mult = 1
var upgrade_cost_dif = 0
var tower_gold_mult = .5
var delay_mult = 2

var goblin_basic = [[]]
var goblin_basic_level = 0
var goblin_basic_max_level = 10
var goblin_basic_delay = 2.0*delay_mult

var mini_orc = [[]]
var mini_orc_level = 0
var mini_orc_max_level = 10 
var mini_orc_delay = 3.0*delay_mult

var goblin_archer =[[]]
var goblin_archer_level = 0
var goblin_archer_max_level = 10
var goblin_archer_delay = 6.0*delay_mult

var goblin_swarm = [[]]
var goblin_swarm_level = 0
var goblin_swarm_max_level = 10
var goblin_swarm_delay = 4.0*delay_mult

var goblin_flight =[[]]
var goblin_flight_level = 0
var goblin_flight_max_level = 10
var goblin_flight_delay = 8.0*delay_mult

var mega_orc = [[]]
var mega_orc_level = 0
var mega_orc_max_level = 10
var mega_orc_delay = 16.0*delay_mult


# maxhealth damage reload range
var health_mult = 1
var tower_basic =  [[10, 1.0, 1.0, 1.0], 
					[15, 1.2, .9, 1.0],
					[20, 1.4, .8, 1.0],
					[25, 1.7, .7, 1.0],
					[30, 2.0, .6, 1.0],
					[35, 2.4, .5, 1.0],
					[40, 2.8, .5, 1.0],
					[45, 3.3, .5, 1.0],
					[50, 3.8, .5, 1.0],
					[55, 4.3, .5, 1.0]]
var tower_basic_gold = 100*tower_gold_mult

var tower_castle = [[10*2, 1.0, .65, 1.3], 
					[15*2, 1.5, .6, 1.3],
					[20*2, 2.0, .55, 1.3],
					[25*2, 2.5, .5, 1.3],
					[30*2, 3.5, .45, 1.3],
					[35*2, 3.0, .4, 1.3],
					[40*2, 3.5, .35, 1.3],
					[45*2, 4.0, .3, 1.3],
					[50*2, 4.5, .25, 1.3],
					[55*2, 5.0, .2, 1.3]]
var tower_castle_gold = 100*tower_gold_mult

var tower_wall =  [[20, 0, 0, 0], 
					[30, 0, 0, 0],
					[40, 0, 0, 0],
					[50, 0, 0, 0],
					[60, 0, 0, 0],
					[70, 0, 0, 0],
					[80, 0, 0, 0],
					[90, 0, 0, 0],
					[100, 0, 0, 0],
					[110, 0, 0, 0]]
var tower_wall_gold = 100*tower_gold_mult

var tower_cannon = [[15, 6.0, 3.0, 0.8], 
					[20, 7.0, 2.9, 0.8],
					[25, 8.0, 2.8, 0.8],
					[30, 9.0, 2.7, 0.8],
					[35, 10.0, 2.6, 0.8],
					[40, 11.0, 2.5, 0.8],
					[45, 12.0, 2.4, 0.8],
					[50, 13.5, 2.3, 0.8],
					[55, 14.0, 2.2, 0.8],
					[60, 15.0, 2.1, 0.8]]
var tower_cannon_gold = 100*tower_gold_mult

var tower_air =    [[20, 2.5, 4.0, 1.4], 
					[25, 3.5, 3.9, 1.4],
					[30, 5.0, 3.8, 1.4],
					[35, 7.0, 3.7, 1.4],
					[40, 9.5, 3.6, 1.4],
					[45, 12.5, 3.5, 1.4],
					[50, 16.0, 3.4, 1.4],
					[55, 20.0, 3.3, 1.4],
					[60, 25.0, 3.2, 1.4],
					[65, 30.0, 3.1, 1.4]]
var tower_air_gold = 100*tower_gold_mult

var tower_plasma =  [[5, 0.5, .5, 1.2], 
					[10, 0.5, .5, 1.2],
					[15, 0.6, .4, 1.2],
					[20, 0.6, .4, 1.2],
					[25, 0.7, .3, 1.2],
					[30, 0.7, .3, 1.2],
					[35, 0.8, .25, 1.2],
					[40, 0.8, .25, 1.2],
					[45, 0.9, .2, 1.2],
					[50, 1.0, .2, 1.2]]
var tower_plasma_gold = 100*tower_gold_mult

var tower_ranger = [[10, 1.0, 2.0, 2.0], 
					[15, 1.2, 1.9, 2.0],
					[20, 1.4, 1.8, 2.0],
					[25, 1.7, 1.7, 2.0],
					[30, 2.0, 1.6, 2.0],
					[35, 2.4, 1.5, 2.0],
					[40, 2.8, 1.4, 2.0],
					[45, 3.3, 1.3, 2.0],
					[50, 3.8, 1.2, 2.0],
					[55, 4.3, 1.1, 2.0]]
var tower_ranger_gold = 100*tower_gold_mult

#func _input(event: InputEvent) -> void:
	#if Input.is_action_just_pressed("full_screen"):
		#fullscreen = not fullscreen
		#toggle_fullscreen()
#
#func toggle_fullscreen():
	#if fullscreen:
		#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_FULLSCREEN)
	#else:
		#DisplayServer.window_set_mode(DisplayServer.WINDOW_MODE_WINDOWED)


# Save data
func save_game():
	var data = {
		"levelstars" = levelstars,
		"upgrades" = upgrades,
		"highest_level" = highest_level
	}

	var file = FileAccess.open("user://savegamegreatgoblinwar.json", FileAccess.WRITE)
	if file:
		file.store_string(JSON.stringify(data))
		file.close()

# Load data
func load_game():
	if not FileAccess.file_exists("user://savegamegreatgoblinwar.json"):
		reset_data()
		return

	var file = FileAccess.open("user://savegamegreatgoblinwar.json", FileAccess.READ)
	var text = file.get_as_text()
	var data = JSON.parse_string(text)
	file.close()

	if typeof(data) == TYPE_DICTIONARY:
		levelstars = data.get("levelstars", [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0])
		upgrades = data.get("upgrades", [[0,0,0,0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0,0,0,0],
				[0,0,0,0,0,0]])
		highest_level = data.get("highest_level", 1)

func clear_data():
	if FileAccess.file_exists("user://savegamegreatgoblinwar.json"):
		DirAccess.remove_absolute(ProjectSettings.globalize_path("user://savegamegreatgoblinwar.json"))
		print("Save data cleared!")


# upgrades/variables
var sound :bool = true

func reset_data():
	levelstars = [0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0]
	upgrades = [[0,0,0,0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0],
				[0,0,0,0,0,0],
				[0,0,0,0,0,0]]
	highest_level = 1
