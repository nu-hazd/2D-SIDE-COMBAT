## A STATE in which the enemy is cooling down from attack one
class_name AssassinEnemyAttackTwoCooldownState
extends BaseStateEnemy


@onready var attack_heavy_windup: AssassinEnemyAttackHeavyWindupState = $"../AttackHeavyWindup"
@onready var dash_back: AssassinDashBackState = $"../DashBack"
@onready var approach: AssassinEnemyApproachState = $"../Approach"



@export var recoveryTime : float = 0.3
var recoveryTimer : float

func onEnter() -> void:
	nextState = null
	recoveryTimer = recoveryTime
	animation_tree.set("parameters/attackLight/blend_position", 0.6) 
	animation_tree["parameters/conditions/attackLight"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackLight"] = false
func process(delta : float) -> void:
	recoveryTimer = max(0, recoveryTimer - delta)
	if recoveryTimer == 0:
		nextState = attack_heavy_windup
		#if enemyReference.playerInAttackRange:
			#if enemyReference.currentHealth / enemyReference.maxHealth <= 0.45:
				#nextState = attack_heavy_windup
			#else:
				#nextState = dash_back
		#else:
			#if randi_range(1,100) <= 30:
				#nextState = approach
			#else:
				#nextState = dash_back
