class_name BaseState
extends Node

@onready var animation_tree : AnimationTree = $"../../AnimationTree"
@onready var playerReference : Player = $"../.."
var nextState : BaseState

func onEnter() -> void:
	pass
func onExit() -> void:
	pass
func process(_delta : float) -> void:
	pass
