## Represents a STATE in which the player is stunned. Stunned player may JUMP or DASH to exit
## this state.
class_name StunState
extends BaseStatePlayer

# Reference linked states
@onready var air: AirState =$"../air"
@onready var dash: DashState = $"../dash"

var stunTimer : float ## Handles the duration of the stun

func onEnter() -> void:
	nextState = null
	stunTimer = playerReference.stunDuration
	animation_tree["parameters/conditions/stun"] = true

func onExit() -> void:
	animation_tree["parameters/conditions/stun"] = false
func process(delta : float) -> void:
	stunTimer = max(0,stunTimer - delta)
	playerReference.poiseRecover(playerReference.poiseRegenerationRate*delta*5)
	if stunTimer == 0:
		if playerReference.jumpBuffer > 0:
			playerReference.velocity.y += playerReference.jumpPower
			nextState = air
		elif Input.is_action_pressed("dash"):
			nextState = dash
