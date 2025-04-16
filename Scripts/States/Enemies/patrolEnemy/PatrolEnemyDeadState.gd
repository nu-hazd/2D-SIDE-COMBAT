class_name PatrolEnemyDeathState
extends BaseStateEnemy

func onEnter() -> void:
	nextState = null
	enemyReference.velocity.x = 0
	animation_tree["parameters/conditions/dead"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/dead"] = false
