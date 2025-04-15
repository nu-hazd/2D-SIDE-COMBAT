class_name StateMachineEnemy
extends Node

@export var initialState : BaseStateEnemy
@onready var animation_tree: AnimationTree = $"../AnimationTree"
@onready var stun: PatrolEnemyStunState = $Stun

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
		currentState.onExit()
		currentState = currentState.nextState
		currentState.onEnter()
		
	currentState.process(delta)
	
