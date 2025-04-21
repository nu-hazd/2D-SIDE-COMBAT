## A STATE in which the enemy is cooling down from a heavy attack
class_name AssassinEnemyAttackHeavyCooldownState
extends BaseStateEnemy

@onready var approach: AssassinEnemyApproachState = $"../Approach"
@onready var attack_heavy_windup: AssassinEnemyAttackHeavyWindupState = $"../AttackHeavyWindup"
@onready var dash_back: AssassinDashBackState = $"../DashBack"


@export var cooldownDuration : float = 0.75
var cooldownTimer : float
func onEnter() -> void:
	nextState = null
	cooldownTimer = cooldownDuration
	animation_tree.set("parameters/attackLight/blend_position", 1.0) 
	animation_tree["parameters/conditions/attackHeavy"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackHeavy"] = false
func process(delta : float) -> void:
	cooldownTimer = max(0, cooldownTimer-delta)
	if cooldownTimer == 0:
		if randi_range(1,100) <= 50:
			nextState = approach
		elif enemyReference.playerInAttackRange && randi_range(1,100) <= 25:
			nextState = attack_heavy_windup
		else:
			nextState = approach
	pass
