class_name Enemy
extends Combatant

@onready var state_machine_enemy: StateMachineEnemy = $StateMachineEnemy

func _ready() -> void:
	super.ready()
	state_machine_enemy.ready()

func _process(delta: float) -> void:
	state_machine_enemy.process(delta)
