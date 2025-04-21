class_name AssassinEnemyStunState
extends BaseStateEnemy

@onready var idle: AssassinEnemyIdleState = $"../Idle"


var stunTimer : float
func onEnter() -> void:
	nextState = null
	enemyReference.velocity.x = 0
	stunTimer = enemyReference.stunDuration
	animation_tree["parameters/conditions/stun"] = true

func onExit() -> void:
	animation_tree["parameters/conditions/stun"] = false
func process(delta : float) -> void:
	stunTimer = max(0,stunTimer - delta)
	if stunTimer == 0:
		nextState = idle
	else: 
		enemyReference.poiseRecover(enemyReference.poiseRegenerationRate*delta*3)

		
	
