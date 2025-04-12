class_name DashState
extends BaseState

@export var dash_speed : int = 300
@export var stamina_cost : int = 20
var dash_duration : float = 0.20
@onready var ground: GroundState = $"../ground"
@onready var air: AirState = $"../air"

func onEnter() -> void:
	nextState = null
	playerReference.consumeStamina(20)
	var direction : float = Input.get_axis("left","right")
	if direction == 0: 
		print(playerReference.sprite_2d.scale.x)
		direction = playerReference.sprite_2d.scale.x
	playerReference.velocity.x = direction * dash_speed
	dash_duration = 0.20
	playerReference.iFrames = 0.20
	animation_tree["parameters/conditions/dash"] = true
func onExit() -> void:
	playerReference.velocity.x = sign(playerReference.velocity.x)*300
	animation_tree["parameters/conditions/dash"] = false
func process(_delta : float) -> void:
		dash_duration -= _delta
		if dash_duration <= 0:
			if playerReference.is_on_floor():
				nextState = ground
			else:
				nextState = air
