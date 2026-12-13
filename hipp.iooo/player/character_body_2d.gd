extends CharacterBody2D

const target_speed = 300.0
@export var accel: float=1
@export var decel: float=1
@export var speedometer: Label
var doom: bool = false


func _process(delta):
	var input_direction = Input.get_vector("player_movement_left","player_movement_right","player_movement_up","player_movement_down")
	var modifyer_state = Input.is_action_pressed("player_movement_modify")
	var wish_speed = input_direction*target_speed
	var AcelDcel: float = delta * (accel if input_direction != Vector2(0, 0) else decel)
	if input_direction != null:
		if modifyer_state == true:
			dash(wish_speed)
		if velocity != wish_speed:
			velocity = lerp(velocity,wish_speed,AcelDcel)
	if speedometer:
		speedometer.text = str(velocity)

func dash(wish:Vector2) -> Vector2:
	if doom == false:
		doom = true
		wish = wish*5
		await  get_tree().create_timer(0.3).timeout
		doom = false
	return wish


func _physics_process(delta ):
	_process(delta)
	move_and_slide()
	


func _on_area_2d_area_entered(area: Area2D):
	if area.is_in_group("enemy"):
		get_tree().reload_current_scene()
		print(get_tree())
		BlobalData.player_start = false


func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.is_in_group("floor"):
		get_tree().reload_current_scene()
