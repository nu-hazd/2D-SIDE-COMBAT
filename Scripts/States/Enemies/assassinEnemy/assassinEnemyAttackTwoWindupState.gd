## A STATE in which the enemy is cooling down from a light attack
class_name AssassinEnemyAttackTwoWindupState
extends BaseStateEnemy

func onEnter() -> void:
	nextState = null
	animation_tree.set("parameters/attackLight/blend_position", 0.0) 
	animation_tree["parameters/conditions/attackLight"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackLight"] = false
func process(_delta : float) -> void:
	pass
