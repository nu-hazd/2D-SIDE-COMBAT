class_name PatrolEnemyIdleState
extends BaseStateEnemy

@onready var attack_windup: PatrolEnemyAttackWindupState = $"../AttackWindup"
@onready var patrol: PatrolEnemyPatrolState = $"../Patrol"
@onready var vision: RayCast2D = $"../../vision"
@onready var chase: PatrolEnemyChaseState = $"../Chase"

var waitTime : float

func onEnter() -> void:
	nextState = null
	enemyReference.velocity.x = 0
	waitTime = randf_range(2.0,3.5)
	animation_tree["parameters/conditions/idle"] = true

func onExit() -> void:
	animation_tree["parameters/conditions/idle"] = false
func process(_delta : float) -> void:
	waitTime-=_delta
	if waitTime <= 0 || vision.get_collider() is Player:
		nextState = patrol
	elif enemyReference.playerInRange():
		nextState = attack_windup
	elif enemyReference.seesPlayer():
		nextState = chase

		
	
