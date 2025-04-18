## Useful resource that can be used to create various base stats for different combatants
class_name StatsResource
extends Resource

# Export all of the variables for ease of access
@export var maxHealth : float = 100.0
@export var physicalAttack : float = 0.00
@export var magicalAttack : float = 0.00 # unimplemented
@export var physicalDefense : float = 0.00
@export var magicalDefense : float = 0.00 #unimplemented
@export var maxPoise : float = 5.00
@export var poiseRegenerationRate : float = 1.00
@export var maxSpeed : float = 100.0
@export var stunDuration : float = 1.5
@export var iFrameDuration : float = 0.2
