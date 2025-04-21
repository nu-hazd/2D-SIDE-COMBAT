## A STATE in which the enemy is winding up a heavy attack
class_name AssassinEnemyAttackHeavyState
extends BaseStateEnemy

@onready var attack_heavy_cooldown: AssassinEnemyAttackHeavyCooldownState = $"../AttackHeavyCooldown"
@onready var attack_heavy: PhysicalAttack = $"../../attackHeavy"

func onEnter() -> void:
	nextState = null
	attack_heavy.attack()
	animation_tree.set("parameters/attackHeavy/blend_position", -0.7) 
	animation_tree["parameters/conditions/attackHeavy"] = true
func onExit() -> void:
	attack_heavy.active = false
	animation_tree["parameters/conditions/attackHeavy"] = false
func process(_delta : float) -> void:
	if !attack_heavy.active:
		nextState = attack_heavy_cooldown
