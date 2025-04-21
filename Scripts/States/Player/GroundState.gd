## Represents a STATE in which the player is grounded. Handles movement using
## lerp (linear interpolation) 

class_name GroundState
extends BaseStatePlayer

# References to all possible states to which the player can travel to
@onready var air: AirState = $"../air"
@onready var attack: AttackState = $"../attack"
@onready var block: BlockState = $"../block"
@onready var dash: DashState = $"../dash"


@export_range(0.0, 1.0) var friction = 0.1 ## How fast the player decelerates 
@export_range(0.0 , 1.0) var acceleration = 0.25 ## How fast the player accelerates


func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/ground"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/ground"] = false
func process(_delta : float) -> void:
	if playerReference.is_on_floor():
		var direction : float = Input.get_axis("left","right") # Which was the player is inputing. -1 : left, 0 : no input, 1 : right.
		if direction != 0:
			playerReference.velocity.x = lerp(playerReference.velocity.x, direction * playerReference.maxSpeed, acceleration)
		else:
			playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, friction)
		if playerReference.jumpBuffer > 0:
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
