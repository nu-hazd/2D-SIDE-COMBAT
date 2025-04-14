class_name AirState
extends BaseState

@export_range(0.0, 1.0) var friction = 0.005
@export_range(0.0 , 1.0) var acceleration = 0.10 
@onready var ground: GroundState = $"../ground"

func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/air"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/air"] = false
func process(_delta : float) -> void:

	if playerReference.is_on_floor():
		var direction : float = Input.get_axis("left","right")
		if direction != 0:
			playerReference.velocity.x = lerp(playerReference.velocity.x, direction * playerReference.maxSpeed, acceleration)
		else:
			playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, friction)
	if playerReference.is_on_floor():
		nextState = ground
	update_tree()

func update_tree():
	animation_tree.set("parameters/Air/blend_position", sign(playerReference.velocity.y)*1) 
