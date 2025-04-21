## A STATE in which the enemy is winding up a light attack
class_name AssassinEnemyAttackTwoState
extends BaseStateEnemy

@onready var attack_two_cooldown: AssassinEnemyAttackTwoCooldownState = $"../AttackTwoCooldown"
@onready var attack_two: PhysicalAttack = $"../../attackTwo"

func onEnter() -> void:
	nextState = null
	attack_two.attack()
	animation_tree.set("parameters/attackLight/blend_position", 0.3) 
	animation_tree["parameters/conditions/attackLight"] = true
func onExit() -> void:
	attack_two.active = false
	animation_tree["parameters/conditions/attackLight"] = false
func process(_delta : float) -> void:
	if !attack_two.active:
		nextState = attack_two_cooldown
