## An enemy that lunges at the player and has an unblockable attack
class_name AssassinEnemy
extends Enemy

@onready var sprite_2d: Sprite2D = $Sprite2D ## Reference to the sprite




var playerReference : Player ## A reference to the player if they are within attack range
var lastKnownX : float = INF ## A variable that remembers the last known position of the player
var hasDashedBackRecently : float = 0
var playerInAttackRange : bool = false ## Read the name

# Initializes the patrol enemy
func _ready():
	super._ready()
	
# Runs every frame
func _process(delta: float) -> void:
	super._process(delta)
	handle_display()
	# Add gravity
	hasDashedBackRecently = max(0, hasDashedBackRecently - delta)
	if playerReference:
		lastKnownX = playerReference.global_position.x
	if !is_on_floor():
		velocity.y += get_gravity().y*delta
	move_and_slide()
func handle_display() -> void:
	if state_machine_enemy.currentState is not AssassinEnemyDeathState:
		if self.global_position.x > lastKnownX:
			sprite_2d.flip_h = true
			$jumpCheck.scale.x = -1
			$groundCheck.scale.x = -1
			$attackOne.scale.x = -1
			$attackTwo.scale.x = -1
			$attackHeavy.scale.x = -1
		else:
			sprite_2d.flip_h = false
			$jumpCheck.scale.x = 1
			$groundCheck.scale.x = 1
			$attackOne.scale.x = 1
			$attackTwo.scale.x = 1
			$attackHeavy.scale.x = 1

@onready var death: AssassinEnemyDeathState = $StateMachineEnemy/Death
func die():
	state_machine_enemy.currentState.nextState = death
	queue_free_timer.start()
func _on_queue_free_timer_timeout() -> void:
	queue_free()
func _on_attack_range_body_entered(_body: Player) -> void:
	playerInAttackRange = true
func _on_attack_range_body_exited(_body: Player) -> void:
	playerInAttackRange = false # Replace with function body.
func _on_player_detection_range_body_entered(body: Player) -> void:
	playerReference = body
func _on_player_detection_range_body_exited(_body: Player) -> void:
	playerReference = null
