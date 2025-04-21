## A STATE in which the enemy is winding a light attack
class_name AssassinEnemyAttackOneWindupState
extends BaseStateEnemy

@onready var attack_one: AssassinEnemyAttackOneState = $"../AttackOne"
@onready var dash_back: AssassinDashBackState = $"../DashBack"

@onready var jump_check: RayCast2D = $"../../jumpCheck"
@export var windupDuration : float = 0.2
var windupTimer : float


func onEnter() -> void:
	nextState = null
	windupTimer = windupDuration
	enemyReference.velocity.x = 0
	animation_tree.set("parameters/attackLight/blend_position", -1) 
	animation_tree["parameters/conditions/attackLight"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attackLight"] = false
func process(delta : float) -> void:
	windupTimer = max(0, windupTimer - delta)
	if windupTimer == 0:
		if (!enemyReference.playerInAttackRange) && (randi_range(1,100) > 75 || jump_check.is_colliding()):
			nextState = dash_back
		else:
			nextState = attack_one
