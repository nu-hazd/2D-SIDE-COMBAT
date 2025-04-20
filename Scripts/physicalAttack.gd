## An area that attemps to deal damage to the TARGET combatant. Handles block and parry logic.
class_name PhysicalAttack
extends Area2D

# Enumerator representing who the attack will hit
enum TARGET {
	ENEMY,
	PLAYER,
	BOTH
}

@onready var active_duration: Timer = $activeDuration ## Timer the handlers active frames
@export var baseDamage : float = 10.0 ## How much damage the attack does without any multiplier
@export var poiseDamage : float = 1.0 ## How much poise damage the attack will deal if blocked
@export var unblockable : bool = false ## If the attack can be blocked
@export var activeDurationSeconds : float = 1.0 ## How long the timer (active frame)  will last
@export var userReference : Combatant ## Who will use the attack
@export var target : TARGET ## What type of combatant the attack will hit
var active : bool = false ## If the attack is active
var combatantsInsideAttack : Array[Combatant] ## Combatants inside of the hitbox
var interactedCombatants : Array[Combatant] ## Combatants that have already taken damage, blocked or parried
	
func _ready() -> void:
	# Depending on target, assign collision layers
	match target:
		TARGET.ENEMY:
			set_collision_mask_value(6, true)
		TARGET.PLAYER:
			set_collision_mask_value(7, true)
		TARGET.BOTH:
			set_collision_mask_value(6, true)
			set_collision_mask_value(7, true)
func _process(_delta: float) -> void:
	if active:
		for combatant in combatantsInsideAttack:
			if !interactedCombatants.has(combatant):
				if unblockable:
					if combatant.isParrying():
						combatant.shader_handler.play("parry")
						userReference.poiseDamage(poiseDamage*2)
					elif !combatant.isInvincible():
						var damageToDo = max(0,baseDamage * (1 + userReference.physicalAttack) - baseDamage * combatant.physicalDefense)
						combatant.damage(damageToDo)
				else:
					if combatant.isParrying():
						combatant.shader_handler.play("parry")
						userReference.poiseDamage(poiseDamage)
					elif combatant.isBlocking():
						combatant.shader_handler.play("block")
						combatant.poiseDamage(baseDamage*poiseDamage)
					elif !combatant.isInvincible():
						var damageToDo = max(0,baseDamage * (1 + userReference.physicalAttack) - baseDamage * combatant.physicalDefense)
						combatant.damage(damageToDo)
				userReference.combatTagTimer = 2.50
				combatant.combatTagTimer = 2.50
				interactedCombatants.push_back(combatant)
func attack() -> void:
	active_duration.wait_time = activeDurationSeconds
	active_duration.start()
	active = true
	
func _on_body_entered(combatant: Combatant) -> void:
	combatantsInsideAttack.push_back(combatant)
func _on_body_exited(combatant: Combatant) -> void:
	combatantsInsideAttack.erase(combatant)

func isActive() -> bool:
	return active
func _on_active_duration_timeout() -> void:
	# Reset the array so we can hit combatants array
	interactedCombatants.clear()
	active = false
