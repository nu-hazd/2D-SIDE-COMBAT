class_name PatrolEnemyAttackWindupState
extends BaseStateEnemy
@onready var attack: PatrolEnemyAttackState = $"../Attack"
@onready var idle: PatrolEnemyIdleState = $"../Idle"

var waitTime : float = 0.5
func onEnter() -> void:
	nextState = null
	enemyReference.facePlayer()
	enemyReference.velocity.x = 0
	waitTime = 0.5
	animation_tree["parameters/conditions/windup"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/windup"] = false
func process(_delta : float) -> void:
	waitTime-=_delta
	if waitTime <= 0:
		if enemyReference.playerInRange():
			nextState = attack
		else:
			nextState = idle
	
