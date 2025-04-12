class_name PatrolEnemyAttackState
extends BaseStateEnemy

@onready var ground_attack: PhysicalAttack = $"../../groundAttack"
@onready var chase: PatrolEnemyChaseState = $"../Chase"
@onready var idle: PatrolEnemyIdleState = $"../Idle"


func onEnter() -> void:
	nextState = null
	enemyReference.consumeStamina(ground_attack.staminaCost)
	ground_attack.attack()
	animation_tree["parameters/conditions/attackGround"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackGround"] = false
func process(_delta : float) -> void:
	if !ground_attack.isActive():
		if enemyReference.seesPlayer():
			nextState = chase
		else:
			nextState = idle
	
