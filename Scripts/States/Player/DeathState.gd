## Represents a STAT in which the player has died

class_name DeathState
extends BaseStatePlayer


func onEnter() -> void:
	nextState = null
	playerReference.velocity.x = 0
	animation_tree["parameters/conditions/dead"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/dead"] = false
