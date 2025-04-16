class_name Enemy
extends Combatant

@onready var state_machine_enemy: StateMachineEnemy = $StateMachineEnemy
@onready var queue_free_timer: Timer = $QueueFreeTimer

func _ready() -> void:
	super.ready()
	state_machine_enemy.ready()

func _process(delta: float) -> void:
	state_machine_enemy.process(delta)
	updateHud()

func updateHud():
	$EnemyHud/HP/hpBar.value = currentHealth / maxHealth * 100
	$EnemyHud/POISE/poisebarLeft.value = currentPoise / maxPoise * 100
	$EnemyHud/POISE/poisebarRight.value = currentPoise / maxPoise * 100
