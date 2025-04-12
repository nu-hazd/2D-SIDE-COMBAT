class_name Player
extends Combatant

@onready var state_machine: StateMachine = $StateMachine
@onready var sprite_2d: Sprite2D = $Sprite2D

func _ready() -> void:
	super.ready()
	state_machine.ready()

func _process(delta: float) -> void:
	$state.text = state_machine.currentState.name 
	state_machine.process(delta)
	updateHud()
	if (Input.is_action_just_pressed("down")):
		position.y += 1
	if velocity.x < 0:
		sprite_2d.scale.x = -1
	elif velocity.x > 0:
		sprite_2d.scale.x = 1
	if not is_on_floor():
		velocity.y += get_gravity().y*delta
	if Input.is_action_just_pressed("debug"):
		testHud()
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


func testHud():
	currentHealth = randf_range(1, maxHealth)
	currentStamina = randf_range(1, maxStamina)
	currentPoise = randf_range(1,maxPoise)
func isBlocking() -> bool:
	return state_machine.currentState is BlockState
