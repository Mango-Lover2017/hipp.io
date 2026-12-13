extends Node2D

var wave_timer: float
var current_wave: int
var list_creation_running: bool = false
var mile_stone1:bool = false
var mile_stone2:bool = false
var spawn_pos: Vector2
@onready var spawns_allowed: Array
@onready var spawns_queued: Array 
var spawns_queue_index_counter: int = 0
var wayve: int = 0
var timer_on: bool = false


@onready var monsta_spawna: Node2D = $"."
@onready var timer: Timer = $Timer

const tri = preload("uid://c0br5kuv368rk")
const quad = preload("uid://dq4i4ym56ud6")
const penta = preload("uid://bq5533uljr3eq")
var OpCost: Dictionary[String,int] = {
	"tri":1,
	"quad":2,
	"penta":3,
	"hexa":5,
	"octa":6
}

var enemyindex: Dictionary[int,String] = {
	int(0):"tri",
	int(1):"quad",
	int(2):"penta",
	int(3):"hexa",
	int(4):"octa",
}

var GRRRIMANGRYindex: Dictionary[String,Variant] = {
	"tri":tri,
	"quad":quad,
	"penta":penta,
	"hexa":null,
	"octa":null,
}

var wowimhelthyindex: Dictionary[String,Variant] = {
	"tri":3,
	"quad":9,
	"penta":30,
	"hexa":6,
	"octa":8,
}

var wowimspeedyindex: Dictionary[String,Variant] = {
	"tri":3,
	"quad":1,
	"penta":.2,
	"hexa":6,
	"octa":8,
}


func list_creation (triagon:bool,quadagon:bool,pentagon:bool,hexagon:bool,octagon:bool,budget:int):
	var spawns_given: Array = [triagon,quadagon,pentagon,hexagon,octagon]
	var index_counter: int = 0
	if list_creation_running == false:
		list_creation_running = true
		for i in spawns_given:
			if spawns_given[index_counter] == true:
				spawns_allowed.append(enemyindex[index_counter])
				print(str("indez %s" % index_counter))
			index_counter += 1
		while budget >= 0:
			var eny_add = spawns_allowed.pick_random()
			var eny_cost = OpCost[eny_add]
			budget -= eny_cost
			spawns_queued.append(str(eny_add))
		list_creation_running = false


func spawing_position(spawm_distance:float):
	var spawn_normd_vect: Vector2 
	var spawn_ang = randf_range(0,360)
	spawn_normd_vect = Vector2.from_angle(deg_to_rad(spawn_ang))
	spawn_pos = spawn_normd_vect*spawm_distance
	print(spawn_pos)


func spawb_enemy (type:Variant):
	var enemy = type.instantiate()
	enemy.global_position = spawn_pos
	enemy.health = wowimhelthyindex[spawns_queued.get(spawns_queue_index_counter)]
	enemy.accel = wowimspeedyindex[spawns_queued.get(spawns_queue_index_counter)]
	get_tree().current_scene.add_child(enemy)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer_on = false

func wave(triagon:bool,quadagon:bool,pentagon:bool,hexagon:bool,octagon:bool,budget:int,distance:float):
	list_creation(triagon,quadagon,pentagon,hexagon,octagon,budget)
	for i in spawns_queued:
		spawing_position(distance)
		spawb_enemy(GRRRIMANGRYindex[spawns_queued.get(spawns_queue_index_counter)])
	spawns_allowed.clear()
	spawns_queued.clear()

func _enter_tree() -> void:
	pass

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if BlobalData.player_start == true:
		if timer_on == false:
			timer_on = true
			timer.start()
	if Input.is_action_just_pressed("player_action_middel"):
		for i in spawns_queued:
			Timer.new()
			spawing_position(500)
			spawb_enemy(GRRRIMANGRYindex[spawns_queued.get(spawns_queue_index_counter)])
			var string_formated = "q in %s at i = %s"
			var straign = string_formated % [spawns_queue_index_counter,int(spawns_queued.size())]
			print(straign)
			spawns_queue_index_counter += 1
		spawns_queue_index_counter = 0
		



func _on_timer_timeout() -> void:
	match wayve:
		2:
			wave(1,0,0,0,0,3,600)
		5:
			wave(1,0,0,0,0,6,1500)
		8:
			wave(false,1,0,0,0,10,700)
		15:
			pass
		30:
			pass
		60:
			pass
		90:
			pass
		120:
			pass
	wayve += 1
	print(wayve)
