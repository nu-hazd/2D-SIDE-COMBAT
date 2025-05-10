## A STATE in which the enemy is approaching the player
class_name AssassinEnemyApproachState
extends BaseStateEnemy

@onready var idle: AssassinEnemyIdleState = $"../Idle"
@onready var dash_back: AssassinDashBackState = $"../DashBack"
@onready var jump_check: RayCast2D = $"../../jumpCheck"
@onready var attack_one_windup: AssassinEnemyAttackOneWindupState = $"../AttackOneWindup"

func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/run"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/run"] = false
func process(_delta : float) -> void:
	if !enemyReference.playerReference:
		nextState = idle
	elif jump_check.is_colliding() && enemyReference.hasDashedBackRecently == 0:
		nextState = dash_back
	elif enemyReference.playerInAttackRange:
		nextState = attack_one_windup
	else:
		enemyReference.velocity.x = lerp(0.0, enemyReference.maxSpeed*sign(enemyReference.playerReference.global_position.x - enemyReference.global_position.x), 0.25)
