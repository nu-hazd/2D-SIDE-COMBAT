## An abstract superclass representing all objects that can battle
class_name Combatant 
extends CharacterBody2D

@onready var shader_handler: AnimationPlayer = $ShaderHandler ## Handles on hit, parry and block shaders
@export var baseStats : StatsResource ## See Scripts/Resources/stats.gd

# Combatant stats
var maxHealth : float
var currentHealth : float
var physicalAttack : float
var magicalAttack : float #unimplemented
var physicalDefense : float
var magicalDefense : float #unimplemented
var currentPoise : float
var maxPoise : float
var maxSpeed : float
var iFramesDuration : float
var iFrames : float = 0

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
	self.maxSpeed = baseStats.maxSpeed
	self.iFramesDuration = baseStats.iFrameDuration

# Runs every frame
func process(delta) -> void:
	iFrames = max(0, iFrames - delta)
	
# Combat handling and other methods
func poiseDamage(poiseDmg : float) -> void: ## Adds poise to combatant's currentPoise
	self.currentPoise = min(maxPoise, currentPoise+poiseDmg)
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
func isParrying() -> bool: 
	return false
func isBlocking() -> bool: 
	return false
func die() -> void:
	pass
