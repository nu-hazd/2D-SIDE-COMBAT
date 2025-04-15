class_name PatrolEnemyStunState
extends BaseStateEnemy

@onready var idle: PatrolEnemyIdleState = $"../Idle"


var stunDurationMax : float = 1.0
var stunTimer : float
func onEnter() -> void:
	nextState = null
	enemyReference.velocity.x = 0
	stunTimer = randf_range(0.5,stunDurationMax)
	animation_tree["parameters/conditions/stun"] = true

func onExit() -> void:
	animation_tree["parameters/conditions/stun"] = false
func process(_delta : float) -> void:
	stunTimer -= _delta
	if stunTimer <= 0:
		nextState = idle
	else: 
		enemyReference.currentPoise = max(0, enemyReference.currentPoise-(_delta*enemyReference.maxPoise*2))

		
	
