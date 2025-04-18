## Same thing as BaseStatePlayer, but for the enemies.
class_name BaseStateEnemy
extends Node

@onready var animation_tree : AnimationTree = $"../../AnimationTree"
@onready var enemyReference : Enemy = $"../../"


var nextState : BaseStateEnemy

func onEnter() -> void:
	pass
func onExit() -> void:
	pass
func process(_delta : float) -> void:
	pass
