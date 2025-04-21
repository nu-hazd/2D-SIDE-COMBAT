## A STATE in which the enemy is cooling down from a light attack


## A STATE in which the enemy is winding a light attack
class_name AssassinEnemyAttackHeavyWindupState
extends BaseStateEnemy

@onready var attack_heavy: AssassinEnemyAttackHeavyState = $"../AttackHeavy"

@export var windupDuration : float = 0.2
var windupTimer : float


func onEnter() -> void:
	nextState = null
	windupTimer = windupDuration
	enemyReference.velocity.x = 0
	enemyReference.displayHeavyIndicator = true
	animation_tree.set("parameters/attackHeavy/blend_position", -1) 
	animation_tree["parameters/conditions/attackHeavy"] = true
func onExit() -> void:
	enemyReference.displayHeavyIndicator = false
	animation_tree["parameters/conditions/attackHeavy"] = false
func process(delta : float) -> void:
	windupTimer = max(0, windupTimer - delta)
	if windupTimer == 0:
		nextState = attack_heavy
