## A STATE in which the enemy is dashing away
class_name AssassinDashBackState
extends BaseStateEnemy
@onready var ground_check: RayCast2D = $"../../groundCheck"
@onready var idle: AssassinEnemyIdleState = $"../Idle"
var preventInstantSwitchTimer : float
func onEnter() -> void:
	nextState = null
	preventInstantSwitchTimer = 0.1
	enemyReference.velocity = Vector2(sign(enemyReference.global_position.x - enemyReference.playerReference.global_position.x)*300,-100)
	animation_tree.set("parameters/air/blend_position", -1) 
	animation_tree["parameters/conditions/air"] = true
func onExit() -> void:
	enemyReference.hasDashedBackRecently = 1.50
	animation_tree["parameters/conditions/air"] = false
func process(delta : float) -> void:
	preventInstantSwitchTimer = max(0, preventInstantSwitchTimer-delta)
	animation_tree.set("parameters/air/blend_position", sign(enemyReference.velocity.y))
	if !ground_check.is_colliding():
		enemyReference.velocity.y = 2000
	if enemyReference.is_on_floor() && preventInstantSwitchTimer == 0:
		nextState = idle
