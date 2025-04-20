## A STATE in which the enemy is cooling down from a light attack
class_name AssassinEnemyAttackHeavyWindupState
extends BaseStateEnemy

func onEnter() -> void:
	nextState = null
	animation_tree.set("parameters/attackLight/blend_position", -1.0) 
	animation_tree["parameters/conditions/attackHeavy"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackHeavy"] = false
func process(_delta : float) -> void:
	pass
