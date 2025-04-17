## Represents a STATE in which the player is dashing. Grant's iFrames and disables
## collision with enemies

class_name DashState
extends BaseStatePlayer


@onready var ground: GroundState = $"../ground"
@onready var air: AirState = $"../air"

var dashDurationTimer : float ## Controls how long the dash lasts based on the player's dash duration variable

func onEnter() -> void:
	nextState = null
	playerReference.set_collision_mask_value(6, false) # Disable collision with enemies
	# Determine which direction to dash
	var direction : float = Input.get_axis("left","right")
	if direction == 0: 
		direction = playerReference.sprite_2d.scale.x # Default to where the player is looking
	playerReference.velocity.x = direction * playerReference.dashSpeed
	dashDurationTimer = playerReference.dashDuration
	playerReference.iFrames = dashDurationTimer
	animation_tree["parameters/conditions/dash"] = true
func onExit() -> void:
	playerReference.set_collision_mask_value(6, true) # Enable collision with enemies
	playerReference.velocity.x = sign(playerReference.velocity.x)*playerReference.maxSpeed
	animation_tree["parameters/conditions/dash"] = false
func process(delta : float) -> void:
		dashDurationTimer = max(0, dashDurationTimer - delta)
		if dashDurationTimer <= 0:
			if playerReference.is_on_floor():
				nextState = ground
			else:
				nextState = air
