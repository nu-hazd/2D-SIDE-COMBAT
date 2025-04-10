class_name StateMachine
extends Node

@onready var ground : GroundState = $ground
@onready var animation_tree: AnimationTree = $"../AnimationTree"

var currentState : BaseState

# Called when the node enters the scene tree for the first time.
func ready() -> void:
	animation_tree["parameters/conditions/ground"] = true
	animation_tree["parameters/conditions/air"]  = false
	currentState = ground
	currentState.onEnter()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func process(delta: float) -> void: 
	if currentState.nextState:
		currentState.onExit()
		currentState = currentState.nextState
		currentState.onEnter()
		
	currentState.process(delta)
	
