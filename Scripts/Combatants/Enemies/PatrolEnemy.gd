class_name PatrolEnemy
extends Enemy

@export var patrolRadius : int = 512

@onready var sprite_2d: Sprite2D = $Sprite2D

@onready var vision: RayCast2D = $vision
@onready var ground_checker: RayCast2D = $groundChecker


var initialPositionX : float
var playerReference : Player

func _ready():
	super._ready()
	initialPositionX = global_position.x
	
	
func _process(delta: float) -> void:
	
	super._process(delta)
	handle_display()
	if !is_on_floor():
		velocity.y += get_gravity().y*delta
	iFrames = max(0,iFrames-delta)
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
