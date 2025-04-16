class_name Player
extends Combatant

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite_2d: Sprite2D = $Sprite2D
signal dead
# Player movement variables
var gravity : float = 900.0 # How fast the player falls. 
var jumpPower : int = -300 # How strong is the player's jump
var jumpBuffer : float = 0.0 # Allows for players to buffer a jump input before hitting the floor
var coyoteTime : float = 0.0 # Allows for players to jump a few frames into being in the air

var isOnJumpableWall : bool = false # Variable used for wall jumping logic
var wallPositionX : float  # Variable used for handling animation sprite flipping

# This function runs everytime the player enters the tree
func _ready() -> void:
	super.ready() # Combatant ready(), initializes stats.
	state_machine.ready() # Readys the state machine
	$CanvasLayer/PlayerHud.visible = true 

# Runs every frame
func _process(delta: float) -> void:
	super.process(delta) # Combatant process. Handles iFrames
	
	coyoteTime = max(0, coyoteTime - delta)
	jumpBuffer  = max(0, jumpBuffer - delta)
	
	state_machine.process(delta) # Delegate logic to the current state
	if state_machine.currentState is not WallClingState:
		handle_display(0)
	if not is_on_floor():
		velocity.y += gravity*delta
	input()
	updateHud()
	debug()
	move_and_slide()
func input() -> void:
	if (Input.is_action_just_pressed("down")):
		position.y += 1 # One way collision
	if Input.is_action_just_pressed("jump"):
		jumpBuffer = 0.1


func updateHud():
	$CanvasLayer/PlayerHud/HP/hpBar.value = currentHealth / maxHealth * 100
	$CanvasLayer/PlayerHud/POISE/poisebarLeft.value = currentPoise / maxPoise * 100
	$CanvasLayer/PlayerHud/POISE/poisebarRight.value = currentPoise / maxPoise * 100
	$CanvasLayer/PlayerHud/HP/num.text = str(int(currentHealth)) + "/" + str(int(maxHealth))


func isBlocking() -> bool:
	return state_machine.currentState is BlockState 
func isParrying() -> bool:
	return state_machine.currentState is BlockState and $StateMachine/block.parryWindow > 0

func handle_display(dir : int) -> void:
	if state_machine.currentState is not WallClingState:
		if velocity.x < 0:
			sprite_2d.scale.x = -1
			$playerAttack.scale.x = -1
		elif  velocity.x > 0:
			sprite_2d.scale.x = 1
			$playerAttack.scale.x = 1
	else:
		sprite_2d.scale.x = dir
		$playerAttack.scale.x = dir

func clingToWall(wallPosX : float):
	self.wallPositionX = wallPosX
	isOnJumpableWall = true

@onready var death: DeathState = $StateMachine/death
func die() -> void:
	state_machine.currentState= death
	dead.emit()

func debug() -> void:
	$state.text =state_machine.currentState.name
	$fram.text = str(iFrames)
