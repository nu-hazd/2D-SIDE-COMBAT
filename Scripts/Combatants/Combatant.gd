## An abstract superclass representing all objects that can battle
class_name Combatant 
extends CharacterBody2D

@onready var shader_handler: AnimationPlayer = $ShaderHandler ## Handles on hit, parry and block shaders
@export var baseStats : StatsResource ## See Scripts/Resources/stats.gd

# Combatant stats
var maxHealth : float ## Maximun amount of health points a Combatant can have
var currentHealth : float ## How many health points a Combatant currently has
var physicalAttack : float ## Attribute determining the percentage bonus that any physical attack cast by this Combatant will have. 0.01 -> 1% bonus damage.
var magicalAttack : float #unimplemented
var physicalDefense : float ## Attribute determining the percentage deduction that any physical attack that damages this Combatant will have. 0.01 -> 1& less damage.
var magicalDefense : float #unimplemented
var currentPoise : float ## How much poise the combatant has. If this value reaches the maxPoise, it will stun the combatant.
var maxPoise : float ## Much much total poise the combatant can have before reaching stun.
var poiseRegenerationRate : float
var maxSpeed : float ## The maximun velocity the combatant can reach. 
var stunDuration : float ## How long, in seconds, the combatant's StunState lasts.
var iFramesDuration : float ## How much seconds of invincibility the combatant recieves on damage.


var iFrames : float = 0.0 ## Invincibility frames timer
var combatTagTimer : float = 0.0 ## Determines whether the combatant has been damaged, block or parried an attack recently



# Initializes the stats
func ready():
	self.maxHealth = baseStats.maxHealth
	self.currentHealth = maxHealth
	self.physicalAttack = baseStats.physicalAttack
	self.physicalDefense = baseStats.physicalDefense
	self.magicalAttack = baseStats.magicalAttack
	self.magicalDefense = baseStats.magicalDefense
	self.maxPoise = baseStats.maxPoise
	self.currentPoise = 0
	self.poiseRegenerationRate = baseStats.poiseRegenerationRate
	self.maxSpeed = baseStats.maxSpeed
	self.stunDuration = baseStats.stunDuration
	self.iFramesDuration = baseStats.iFrameDuration

# Runs every frame
func process(delta) -> void:
	iFrames = max(0, iFrames - delta)
	combatTagTimer = max(0, combatTagTimer - delta)
	if combatTagTimer == 0:
		poiseRecover(poiseRegenerationRate*delta)
		print(self.name + "is recovering")
# Combat handling and other methods
func poiseDamage(poiseDmg : float) -> void: ## Adds poise to combatant's currentPoise
	self.currentPoise = min(maxPoise, currentPoise+poiseDmg)
func poiseRecover(poiseRec : float) -> void: ## Deducts poise from the combatant's currentPoise
	self.currentPoise = max(0, currentPoise - poiseRec)
func damage(dmg : float) -> void: ## Damage the combatant
	self.currentHealth = max(0, currentHealth - dmg)
	iFrames = iFramesDuration
	shader_handler.play("damage")
	if currentHealth <= 0: # Check if the combatant has no health
		self.die()
func heal(healAmount : float): ## Heals the combatant
	self.currentHealth = min(maxHealth, currentHealth + healAmount)
func isInvincible() -> bool:
	return iFrames > 0

# Abstract methods to be implemented by each combatant
func isParrying() -> bool: ## Returns true if the combatant is parrying, false otherwise. Some combatants may not implement this method.
	return false
func isBlocking() -> bool:  ## Returns true if the combatant is blocking, false otherwise. Some combatants may not implement this method.
	return false
func die() -> void: ## Triggers when the combatant's HP reaches 0. On death effects may be defined here within each enemie's script.
	pass
