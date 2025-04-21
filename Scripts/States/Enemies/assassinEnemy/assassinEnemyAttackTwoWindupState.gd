## A STATE in which the enemy is cooling down from a light attack
class_name AssassinEnemyAttackTwoWindupState
extends BaseStateEnemy

@onready var attack_two: AssassinEnemyAttackTwoState = $"../AttackTwo"


@export var windupDuration : float = 0.2
var windupTimer : float

func onEnter() -> void:
	nextState = null
	animation_tree.set("parameters/attackLight/blend_position", 0.0) 
	animation_tree["parameters/conditions/attackLight"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackLight"] = false
func process(delta : float) -> void:
	windupTimer = max(0, windupTimer - delta)
	if windupTimer == 0:
		nextState = attack_two
