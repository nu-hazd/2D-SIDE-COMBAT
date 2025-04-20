## A STATE in which the enemy is looking for the player
class_name AssassinEnemyIdleState
extends BaseStateEnemy

func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/idle"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/idle"] = false
func process(_delta : float) -> void:
	pass
