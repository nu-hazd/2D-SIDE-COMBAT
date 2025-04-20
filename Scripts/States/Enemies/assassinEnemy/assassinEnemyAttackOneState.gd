## A STATE in which the enemy is winding up a light attack
class_name AssassinEnemyAttackOneState
extends BaseStateEnemy

func onEnter() -> void:
	nextState = null
	animation_tree.set("parameters/attackLight/blend_position", -0.7) 
	animation_tree["parameters/conditions/run"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/run"] = false
func process(_delta : float) -> void:
	pass
