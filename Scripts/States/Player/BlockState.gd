class_name BlockState
extends BaseState

@onready var air: AirState =$"../air"
@onready var ground: GroundState = $"../ground"


func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/block"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/block"] = false
func process(_delta : float) -> void:
	playerReference.grantStamina(7*_delta)
	if !Input.is_action_pressed("block"):
		if playerReference.is_on_floor():
			nextState = ground
		else:
			nextState = air
	playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, .90)
