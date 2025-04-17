## Represents the user being in the air
class_name AirState
extends BaseStatePlayer

@export_range(0.0, 1.0) var friction = 0.005 ##  How fast the player looses speed whenever they aren't inputing
@export_range(0.0 , 1.0) var acceleration = 0.10 ## How much the player can influence the direction of their movement
@onready var ground: GroundState = $"../ground" ## Reference to the ground state
@onready var wall_cling: WallClingState = $"../wallCling" ## Reference to wall cling state


func onEnter() -> void:
	nextState = null
	animation_tree["parameters/conditions/air"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/air"] = false
func process(_delta : float) -> void:
	if !playerReference.is_on_floor():
		if playerReference.isOnJumpableWall:
			nextState = wall_cling
		elif playerReference.coyoteTime > 0 && playerReference.jumpBuffer > 0:
			playerReference.velocity.y = playerReference.jumpPower 
			playerReference.coyoteTime = 0
		else:
			# Movement linear interpolation logic
			var direction : float = Input.get_axis("left","right")
			if direction != 0:
				playerReference.velocity.x = lerp(playerReference.velocity.x, direction * playerReference.maxSpeed, acceleration)
			else:
				playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, friction)
	else: # Playes is on floor
		nextState = ground
	update_tree()

## Updates the ground animation BlendSpace1D inside of the animation tree. 
## Depending on the sign of the velocity, a different animation will be played.
func update_tree():
	animation_tree.set("parameters/Air/blend_position", sign(playerReference.velocity.y)*1) 
