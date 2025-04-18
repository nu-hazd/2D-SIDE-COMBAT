## This class manages BaseStatePlayer states. It will call onEnter(), onExit() and process(delta) methods
## of said states. I
class_name StateMachinePlayer
extends Node

@export var initialState : BaseStatePlayer ## What state the player will begin the game in.
var currentState : BaseStatePlayer ## What state is being processd within the StateMachine.

# Called when the node enters the scene tree for the first time.
func ready() -> void:
	currentState = initialState
	currentState.onEnter()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func process(delta: float) -> void: 
	if currentState.nextState: 
		currentState.onExit()
		currentState = currentState.nextState
		currentState.onEnter()
		
	currentState.process(delta)
	
