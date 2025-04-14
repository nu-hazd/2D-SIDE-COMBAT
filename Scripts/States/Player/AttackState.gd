class_name AttackState
extends BaseState

@onready var air: AirState =$"../air"
@onready var ground: GroundState = $"../ground"
@onready var player_attack: PhysicalAttack = $"../../playerAttack"


func onEnter() -> void:
	nextState = null
	playerReference.consumeStamina(player_attack.staminaCost)
	player_attack.attack()
	animation_tree["parameters/conditions/attack"] = true
func onExit() -> void:
	animation_tree["parameters/conditions/attack"] = false
func process(_delta : float) -> void:
	if !player_attack.isActive():
		if playerReference.is_on_floor():
			nextState = ground
		else:
			nextState = air
	playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, .90)
