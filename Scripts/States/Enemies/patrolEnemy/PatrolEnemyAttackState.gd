class_name PatrolEnemyAttackState
extends BaseStateEnemy

@onready var ground_attack: PhysicalAttack = $"../../groundAttack"
@onready var chase: PatrolEnemyChaseState = $"../Chase"
@onready var idle: PatrolEnemyIdleState = $"../Idle"


func onEnter() -> void:
	nextState = null
	ground_attack.attack()
	animation_tree["parameters/conditions/attackGround"] = true
func onExit() -> void:
	ground_attack.active = false
	animation_tree["parameters/conditions/attackGround"] = false
func process(_delta : float) -> void:
	if !ground_attack.isActive():
		if enemyReference.seesPlayer():
			nextState = chase
		else:
			nextState = idle
	
