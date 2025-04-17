## Abstract representation of a STATE in which the PLAYER can be in. Each state will have their own implementation
## of the abstract methods.
class_name BaseStatePlayer
extends Node

@onready var animation_tree : AnimationTree = $"../../AnimationTree" ## Reference to the animation tree for animation handling
@onready var playerReference : Player = $"../.." ## Reference to the player
var nextState : BaseStatePlayer ## Reference to the next state. If the reference exists ( != null ), the state machine will change states.


## Whenever the state is switched in, this function is called.
## Normally it will update the animation_tree with its corresponding parameter, setting it to true.
func onEnter() -> void:
	pass
## Whenever the state is switched out, this function is called.
## Normally it will update the animation_tree with its corresponding parameter, setting it to false.
func onExit() -> void:
	pass
## Runs every frame
func process(_delta : float) -> void:
	pass
