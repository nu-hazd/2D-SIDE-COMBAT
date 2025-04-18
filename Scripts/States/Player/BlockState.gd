## Represents a STATE in which the player is blocking/parrying

class_name BlockState
extends BaseStatePlayer

# Reference to all possible states (excluding STUN and DEATH) to which ATTACK can travel to
@onready var air: AirState =$"../air"
@onready var ground: GroundState = $"../ground"
@onready var stun: StunState = $"../stun"
var parryWindowTimer : float ## How long, in seconds, the block counts as a parry.

func onEnter() -> void:
	nextState = null
	parryWindowTimer = playerReference.parryWindow
	animation_tree["parameters/conditions/block"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/block"] = false
func process(delta : float) -> void:
	
	parryWindowTimer = max(0, parryWindowTimer - delta)

	if playerReference.currentPoise >= playerReference.maxPoise:
		nextState = stun
	elif !Input.is_action_pressed("block"):
		if playerReference.is_on_floor():
			nextState = ground
		else:
			nextState = air
	playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, .90)
