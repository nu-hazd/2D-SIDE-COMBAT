class_name WallClingState
extends BaseStatePlayer

@onready var air: AirState = $"../air"
@onready var attack: AttackState = $"../attack"


var wallPos : int
var jumpPower : int = -300

func onEnter() -> void:
	nextState = null
	playerReference.gravity = 0
	playerReference.velocity = Vector2.ZERO
	wallPos = sign(playerReference.wallPositionX - playerReference.global_position.x)
	playerReference.handle_display(-wallPos)
	animation_tree["parameters/conditions/wallCling"] = true
func onExit() -> void:
	playerReference.gravity = 900
	playerReference.isOnJumpableWall = false
	animation_tree["parameters/conditions/wallCling"] = false
func process(_delta : float) -> void:
	var direction : float = Input.get_axis("left","right")
	if Input.is_action_just_pressed("jump"):
		playerReference.velocity += Vector2(-wallPos*200,jumpPower)
		nextState = air
	elif Input.is_action_just_pressed("light_attack"):
		nextState = attack
	elif direction == 0 || direction  != wallPos:
		nextState = air
