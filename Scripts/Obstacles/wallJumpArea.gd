## Simple Area2D extension that switches a boolean inside of Player
class_name WallJumpArea
extends Area2D


func _on_body_entered(body: Node2D) -> void:
	if body is Player:
		body.clingToWall(self.global_position.x)
func _on_body_exited(body: Node2D) -> void:
	if body is Player:
		body.isOnJumpableWall = false
