## A STATE in which the enemy is approaching the player
class_name AssassinEnemyApproachState
extends BaseStateEnemy

func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/run"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/run"] = false
func process(_delta : float) -> void:
	pass
