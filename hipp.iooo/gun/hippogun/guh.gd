extends Node2D
@onready var bang_: AudioStreamPlayer = $"bang!"

var bullet
@export var cooldown: float=2
@export var shootgun_cooldown: float=.5
@export var shotgun_window:float = 0.09
@onready var marker_2d: Marker2D = $Marker2D
var held_time: float
var shootgun_timer: float
var plsdontshoot = false
var fuckingOMN = true
var recovery = .5



func spawb_bublets ():
	var buhlet = bullet.instantiate()
	buhlet.global_position = marker_2d.global_position
	get_tree().current_scene.add_child(buhlet)
	await get_tree().create_timer(1/cooldown).timeout

func timer (sujoct: float, timer_upperbound: float, tikspeeed: float):
	sujoct -= tikspeeed
	sujoct = clampf(sujoct,0,timer_upperbound)

func pleaseee():
	plsdontshoot = true
	await get_tree().create_timer(recovery).timeout
	plsdontshoot = false

func shoot():
	if plsdontshoot == false:
		if fuckingOMN == true:
			fuckingOMN = false
			spawb_bublets()
			bang_.play()
			await get_tree().create_timer(1/cooldown).timeout
			fuckingOMN = true
			

func shootgun():
	if plsdontshoot == false:
		if shootgun_timer != 0:
			print("bro to fast")
			print(shootgun_timer)
		else:
			for i in range(0,30):
				spawb_bublets()
			recovery = 1.5
			pleaseee()


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	bullet = preload("res://gun/bullet/bullet.tscn")


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	timer(shootgun_cooldown,.5,delta)
	rotation_degrees = wrap(rotation_degrees,0,360)
	if rotation_degrees >= 90 and rotation_degrees <= 270:
		scale.y = -1
		scale.y = 1
	if Input.is_action_pressed("player_action_left"):
		held_time += delta
		shoot()



func _input(event: InputEvent) -> void:
	if event.is_action_released("player_action_left"):
		print(recovery)
		if held_time != 0:
			if held_time <= shotgun_window:
				shootgun()
				print(str("bro im shootgoon %s" % held_time))
				held_time = 0
			else:
				print(str("bro im held time %s" % held_time))
				held_time = 0
		else:
			pass
