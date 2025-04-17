class_name StateMachinePlayer
extends Node

@export var initialState : BaseStatePlayer
@onready var animation_tree: AnimationTree = $"../AnimationTree"

var currentState : BaseStatePlayer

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
	
