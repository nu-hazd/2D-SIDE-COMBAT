class_name StunState
extends BaseState

@onready var air: AirState =$"../air"
@onready var dash: DashState = $"../dash"



@export var stunDuration = 1.0
var stunTimer : float

func onEnter() -> void:
	nextState = null
	stunDuration = stunDuration
	animation_tree["parameters/conditions/stun"] = true

func onExit() -> void:
	animation_tree["parameters/conditions/stun"] = false
func process(_delta : float) -> void:
	stunDuration -= _delta
	playerReference.grantStamina(20*_delta)
	playerReference.currentPoise = max(0, playerReference.currentPoise-10*_delta)
	if stunDuration <= 0:
		if playerReference.jumpBuffer > 0:
			playerReference.velocity.y += playerReference.jumpPower
			nextState = air
		elif Input.is_action_pressed("dash"):
			nextState = dash
