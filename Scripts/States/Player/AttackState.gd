## Represents a STATE in which the player is attacking
class_name AttackState
extends BaseStatePlayer

# Reference to all possible states (excluding STUN and DEATH) to which ATTACK can travel to
@onready var air: AirState = $"../air" 
@onready var ground: GroundState = $"../ground"
@onready var player_attack: PhysicalAttack = $"../../playerAttack"


func onEnter() -> void:
	nextState = null
	player_attack.attack()
	animation_tree["parameters/conditions/attack"] = true
func onExit() -> void:
	player_attack.active = false
	animation_tree["parameters/conditions/attack"] = false
func process(_delta : float) -> void:
	if !player_attack.isActive():
		if playerReference.is_on_floor():
			nextState = ground
		else:
			nextState = air
	playerReference.velocity.x = lerp(playerReference.velocity.x, 0.0, .90)
