## An enemy that moves sideways and chases the player whenever he sees them
class_name PatrolEnemy
extends Enemy

@export var patrolRadius : int = 512 ## How far the enemy can wander 

@onready var sprite_2d: Sprite2D = $Sprite2D ## Reference to the sprite

@onready var vision: RayCast2D = $vision ## Collides with the player
@onready var ground_checker: RayCast2D = $groundChecker ## Checks if there is ground in front if the enemy


var initialPositionX : float ## Serves an an anchor. An enemy will only patrol up to this position + patrolRadius
var playerReference : Player ## A reference to the player if they are within attack range

# Initializes the patrol enemy
func _ready():
	super._ready()
	initialPositionX = global_position.x
	
# Runs every frame
func _process(delta: float) -> void:
	super._process(delta)
	handle_display()
	# Add gravity
	if !is_on_floor():
		velocity.y += get_gravity().y*delta
	$hp.text = state_machine_enemy.currentState.name
	move_and_slide()

func seesPlayer() -> bool:
	return vision.get_collider() is Player
func playerInRange() -> bool:
	if playerReference:
		return true
	return false
func handle_display() -> void:
	if velocity.x < 0:
		sprite_2d.flip_h = true
		$vision.scale.x = -1
		$groundChecker.scale.x = -1
		$groundAttack.scale.x = -1
	elif  velocity.x > 0:
		sprite_2d.flip_h = false
		$vision.scale.x = 1
		$groundChecker.scale.x = 1
		$groundAttack.scale.x = 1
func facePlayer() -> void:
	if playerReference:
		velocity.x = sign(playerReference.global_position.x - global_position.x )*0.001
	else:
		velocity.x = 0.001
	handle_display()
	velocity.x = 0
	
@onready var death: PatrolEnemyDeathState = $StateMachineEnemy/Death
func die():
	state_machine_enemy.currentState.nextState = death
	queue_free_timer.start()
func _on_attack_player_range_body_entered(body: Node2D) -> void:
	if body is Player:
		playerReference = body
func _on_attack_player_range_body_exited(body: Node2D) -> void:
	if body is Player:
		playerReference = null
func _on_queue_free_timer_timeout() -> void:
	queue_free()
