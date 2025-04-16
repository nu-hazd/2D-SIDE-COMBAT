class_name PatrolEnemyPatrolState
extends BaseStateEnemy
@onready var idle: PatrolEnemyIdleState = $"../Idle"
@onready var chase: PatrolEnemyChaseState = $"../Chase"
@onready var attack_windup: PatrolEnemyAttackWindupState = $"../AttackWindup"
@export_range(0.5,5, 0.1) var patrolDuration : float
var patrolTime : float
var direction : bool
func onEnter() -> void:
	nextState = null
	direction= randi_range(0,1)
	patrolTime = randf_range(0.5, patrolDuration)
	animation_tree["parameters/conditions/run"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/run"] = false
func process(_delta : float) -> void:
	patrolTime -= _delta
	if patrolTime <= 0:
		nextState = idle
	elif enemyReference.playerInRange():
		nextState = attack_windup
	elif enemyReference.seesPlayer():
		nextState = chase
	else:
		if !enemyReference.ground_checker.get_collider():
			direction = !direction
		elif abs(enemyReference.initialPositionX - enemyReference.global_position.x) > enemyReference.patrolRadius:
			direction = enemyReference.initialPositionX > enemyReference.global_position.x
		if direction: # 
			enemyReference.velocity.x = enemyReference.maxSpeed * _delta
		else:
			enemyReference.velocity.x = -enemyReference.maxSpeed * _delta
		enemyReference.handle_display()
	
