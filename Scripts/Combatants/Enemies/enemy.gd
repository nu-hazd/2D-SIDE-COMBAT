## Abstract superclass that all enemies will inherit from
class_name Enemy 
extends Combatant

@onready var state_machine_enemy: StateMachineEnemy = $StateMachineEnemy ## Delegates logic to separate states
@onready var queue_free_timer: Timer = $QueueFreeTimer ## Controls how long an enemy takes to despawn after dying
var displayHeavyIndicator : bool = false
# Initializes an enemy
func _ready() -> void:
	super.ready() 
	state_machine_enemy.ready()
# Runs every frame
func _process(delta: float) -> void:
	super.process(delta)
	state_machine_enemy.process(delta)
	$state.text = state_machine_enemy.currentState.name
	updateHud()

# Updates the enemy's current poise and health
func updateHud():
	$EnemyHud/HP/hpBar.value = currentHealth / maxHealth * 100
	$EnemyHud/POISE/poisebarLeft.value = currentPoise / maxPoise * 100
	$EnemyHud/POISE/poisebarRight.value = currentPoise / maxPoise * 100
	$EnemyHud/heavyIndicator.visible = displayHeavyIndicator
func toggleHeavyIndicator():
	displayHeavyIndicator = !displayHeavyIndicator
