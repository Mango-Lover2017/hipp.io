extends CharacterBody2D


var health: int = 10
@export var bouncey: float = 1.3
var shot_destination: Vector2
@onready var hippo: CharacterBody2D = $"../hippo"
@export var Target_vel: Vector2 = Vector2(300.0,300.0)
@export var init_vel_vari: float = 1200
@export var accel:float
@export var kill_speed: float = 0
@export var kill_speed_range: float = 1
@export var bloom: float = 1
var chase_vector: Vector2
var chase_dir: Vector2
var launch_vel
@onready var yeowch: AudioStreamPlayer = $ouach

func _process(_delta: float) -> void:
	look_at(hippo.global_position)
	if health != 0:
		health = maxi(health,0)
	if health == 0:
		print(BlobalData.player_start)
		queue_free()
		BlobalData.player_start = true
		print(BlobalData.player_start)
func _enter_tree() -> void:
	pass

func _physics_process(delta: float) -> void:
	chase_dir = Vector2(hippo.global_position-global_position).normalized()
	chase_vector = chase_dir*Target_vel
	velocity = lerp(velocity,chase_vector,accel*delta)
	var collision = move_and_collide(velocity*delta,false,3,true)
	if collision:
		velocity = (velocity.bounce(collision.get_normal()))*1.05


func _on_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("bullets"):
		yeowch.play()
		health -= 1
		print("health is %s" % health)


func _on_navigation_agent_2d_velocity_computed(safe_velocity: Vector2) -> void:
	velocity = safe_velocity
