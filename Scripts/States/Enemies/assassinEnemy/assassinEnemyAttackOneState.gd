## A STATE in which the enemy is winding up a light attack
class_name AssassinEnemyAttackOneState
extends BaseStateEnemy

@onready var attack_one_cooldown: AssassinEnemyAttackOneCooldownState = $"../AttackOneCooldown"
@onready var attack_one: PhysicalAttack = $"../../attackOne"

func onEnter() -> void:
	nextState = null
	attack_one.attack()
	animation_tree.set("parameters/attackLight/blend_position", -0.7) 
	animation_tree["parameters/conditions/attackLight"] = true
func onExit() -> void:
	attack_one.active = false
	animation_tree["parameters/conditions/attackLight"] = false
func process(_delta : float) -> void:
	if !attack_one.active:
		nextState = attack_one_cooldown
