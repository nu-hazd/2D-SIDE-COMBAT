class_name PatrolEnemyChaseState
extends BaseStateEnemy

@onready var idle: PatrolEnemyIdleState = $"../Idle"
@onready var attack_windup: PatrolEnemyAttackWindupState = $"../AttackWindup"


@export var patience : float = 2.0
var interestTimer : float
var lastKnownX : float
func onEnter() -> void:
	nextState = null
	if enemyReference.seesPlayer():
		lastKnownX  = enemyReference.vision.get_collider().global_position.x
	else:
		lastKnownX = enemyReference.global_positionl.x
	interestTimer = patience
	animation_tree["parameters/conditions/run"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/run"] = false
func process(_delta : float) -> void:
	if enemyReference.seesPlayer():
		lastKnownX  = enemyReference.vision.get_collider().global_position.x
		interestTimer = patience
	else:
		interestTimer -= _delta
	if interestTimer <= 0:
		nextState = idle
	elif enemyReference.playerInRange():
		nextState = attack_windup
	elif !enemyReference.ground_checker.get_collider():
		enemyReference.velocity.x = 0
	else:
		enemyReference.velocity.x = enemyReference.maxSpeed*_delta*2*sign(lastKnownX-enemyReference.global_position.x)
