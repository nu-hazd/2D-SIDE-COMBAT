## State machine but for the enemy. See StateMachinePlayer.gd. The only difference
## is that this state machine relies on basic A.I. instead of user input
class_name StateMachineEnemy
extends Node

@export var initialState : BaseStateEnemy
@onready var stun: AssassinEnemyStunState = $Stun ## Bad implementation but it works

var currentState : BaseStateEnemy

# Called when the node enters the scene tree for the first time.
func ready() -> void:
	currentState = initialState
	currentState.onEnter()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func process(delta: float) -> void: 
	if currentState.enemyReference.currentPoise >=  currentState.enemyReference.maxPoise:
		currentState.nextState = stun
	if currentState.nextState:
		print("exited: " + currentState.name)
		currentState.onExit()
		currentState = currentState.nextState
		print("entered: " + currentState.name)
		currentState.onEnter()
	currentState.process(delta)
	
