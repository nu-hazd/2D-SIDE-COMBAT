class_name DeathState
extends BaseState


func onEnter() -> void:
	nextState = null
	playerReference.velocity.x = 0
	animation_tree["parameters/conditions/dead"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/dead"] = false
