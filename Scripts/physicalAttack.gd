class_name PhysicalAttack
extends Area2D

enum TARGET {
	ENEMY,
	PLAYER,
	BOTH
}
@onready var active_duration: Timer = $activeDuration
@export var baseDamage : float = 10.0
@export var staminaCost : float = 5.0
@export_range(0.0,1.0) var poiseDamage : float = 0.1
@export var activeDurationSeconds : float = 1.0
@export var userReference : Combatant
@export var target : TARGET
var active : bool = false
var combatantsInsideAttack : Array[Combatant]
var interactedCombatants : Array[Combatant] 
	
func _ready() -> void:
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
				if combatant.isParrying():
					combatant.shader_handler.play("parry")
					userReference.currentPoise += baseDamage*poiseDamage
				elif combatant.isBlocking():
					combatant.shader_handler.play("block")
					combatant.currentPoise += baseDamage*poiseDamage
				elif !combatant.isInvincible():
					var damageToDo = max(0,baseDamage * (1 + userReference.physicalAttack) - baseDamage * combatant.physicalDefense)
					combatant.damage(damageToDo)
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
	interactedCombatants.clear()
	active = false
