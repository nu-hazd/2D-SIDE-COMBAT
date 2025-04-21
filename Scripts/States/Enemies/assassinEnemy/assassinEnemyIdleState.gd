## A STATE in which the enemy is idle
class_name AssassinEnemyIdleState
extends BaseStateEnemy

@onready var approach: AssassinEnemyApproachState = $"../Approach"
@onready var dash_back: AssassinDashBackState = $"../DashBack"


func onEnter() -> void:
	nextState = null
	enemyReference.velocity.x = 0
	animation_tree["parameters/conditions/idle"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/idle"] = false
func process(_delta : float) -> void:
	if enemyReference.playerReference:
		var ran : int = randi_range(1,100)
		if ran > 90:
			nextState = dash_back
		else:
			nextState = approach
