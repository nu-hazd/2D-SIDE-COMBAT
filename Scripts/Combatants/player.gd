class_name Player
extends Combatant

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite_2d: Sprite2D = $Sprite2D
var gravity : float = 900.0
var jumpBuffer : float = 0.0
var coyoteTime : float = 0.0
var isOnJumpableWall : bool = false
var wallPositionX : float 
func _ready() -> void:
	super.ready()
	state_machine.ready()
	$CanvasLayer/PlayerHud.visible = true
	sprite_2d.material.set("shader_parameter/tint", Color(10,10,10))

func _process(delta: float) -> void:
	super.process(delta)
	coyoteTime -= delta
	jumpBuffer -= delta
	$state.text =state_machine.currentState.name
	$fram.text = str(iFrames)
	state_machine.process(delta)
	updateHud()
	if state_machine.currentState is not WallClingState:
		handle_display(0)
	if (Input.is_action_just_pressed("down")):
		position.y += 1
	if not is_on_floor():
		velocity.y += gravity*delta
	if Input.is_action_just_pressed("jump"):
		jumpBuffer = 0.1
	if Input.is_action_just_pressed("debug"):
		print($playerAttack.combatantsInsideAttack.size())
	move_and_slide()

func updateHud():
	#if currentPoise <= 0:
		#$CanvasLayer/PlayerHud/POISE.visible = false
	$CanvasLayer/PlayerHud/HP/hpBar.value = currentHealth / maxHealth * 100
	$CanvasLayer/PlayerHud/STAMINA/staminaBar.value = currentStamina / maxStamina * 100
	$CanvasLayer/PlayerHud/POISE/poisebarLeft.value = currentPoise / maxPoise * 100
	$CanvasLayer/PlayerHud/POISE/poisebarRight.value = currentPoise / maxPoise * 100
	$CanvasLayer/PlayerHud/HP/num.text = str(int(currentHealth)) + "/" + str(int(maxHealth))
	$CanvasLayer/PlayerHud/STAMINA/num.text = str(int(currentStamina)) + "/" + str(int(maxStamina))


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


func die():
	print("ded")
