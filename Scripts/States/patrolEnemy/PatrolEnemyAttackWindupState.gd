class_name PatrolEnemyAttackWindupState
extends BaseState

func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/idle"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/idle"] = false
func process(_delta : float) -> void:
	
	pass
