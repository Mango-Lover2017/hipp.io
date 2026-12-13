extends CharacterBody2D


@export var init_vel: float = 300.0
@export var init_vel_vari: float = 30
@export var decel = 1
@export var kill_speed: float = 0
@export var kill_speed_range: float = 1
@export var bloom: float = 1
var killspeed_vect = Vector2(kill_speed,kill_speed)


func _process(_delta: float) -> void:
	fuckyou()
	
func _enter_tree() -> void:
	var launch_anlge: float
	var launch_vel : float
	var launch_dir = Vector2(get_global_mouse_position()-global_position ).normalized()
	var launch_anlge_vari = randf_range(bloom*-1,bloom)
	var launch_vel_vari = randf_range(init_vel_vari*-1,init_vel_vari)
	launch_anlge = (launch_dir.angle())+deg_to_rad(launch_anlge_vari)
	launch_vel = init_vel+launch_vel_vari
	rotation = launch_anlge
	velocity = launch_vel*Vector2.from_angle(launch_anlge)

func _physics_process(delta: float) -> void:
	velocity = lerp(velocity,Vector2(0,0),decel*delta)
	move_and_slide()
	fuckyou()

func fuckyou() -> void:
	if velocity != killspeed_vect: 
		if Blobalfuncs.vector_range_checkf(velocity, killspeed_vect, kill_speed_range) == true:
			queue_free()


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemy"):
		queue_free()
