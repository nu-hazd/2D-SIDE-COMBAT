class_name GroundState
extends BaseState

@onready var air: AirState = $"../air"
@onready var attack: AttackState = $"../attack"
@onready var block: BlockState = $"../block"
@onready var dash: DashState = $"../dash"


@export_range(0.0, 1.0) var friction = 0.1
@export_range(0.0 , 1.0) var acceleration = 0.25


func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/ground"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/ground"] = false
func process(_delta : float) -> void:
	if playerReference.is_on_floor():
		var direction : float = Input.get_axis("left","right")
		if direction != 0:
			playerReference.velocity.x = lerp(playerReference.velocity.x, direction * playerReference.maxSpeed, acceleration)
		else:
			playerReference.currentPoise = max(0,playerReference.currentPoise-_delta*2)
			playerReference.grantStamina(5*_delta)
			playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, friction)
		if playerReference.jumpBuffer > 0:
			playerReference.consumeStamina(5)
			playerReference.velocity.y += playerReference.jumpPower 
			nextState = air
		elif Input.is_action_just_pressed("light_attack"):
			nextState = attack
		elif Input.is_action_pressed("block"):
			nextState = block
		elif Input.is_action_just_pressed("dash"):
			nextState = dash
	else:
		playerReference.coyoteTime = 0.2
		nextState = air
	update_tree()

func update_tree():
	animation_tree.set("parameters/Ground/blend_position", abs(playerReference.velocity.x)/ playerReference.maxSpeed) 

#@export var speed = 1200
#@export var jump_speed = -1800
#@export var gravity = 4000
#@export_range(0.0, 1.0) var friction = 0.1
#@export_range(0.0 , 1.0) var acceleration = 0.25
#
#
#func _physics_process(delta):
	#velocity.y += gravity * delta
	#var dir = Input.get_axis("walk_left", "walk_right")
	#if dir != 0:
		#velocity.x = lerp(velocity.x, dir * speed, acceleration)
	#else:
		#velocity.x = lerp(velocity.x, 0.0, friction)
#
	#move_and_slide()
	#if Input.is_action_just_pressed("jump") and is_on_floor():
		#velocity.y = jump_speed
