class_name Combatant
extends CharacterBody2D

@onready var shader_handler: AnimationPlayer = $ShaderHandler
@export var baseStats : StatsResource

var maxHealth : float
var currentHealth : float
var physicalAttack : float
var magicalAttack : float
var physicalDefense : float
var magicalDefense : float
var currentPoise : float
var maxPoise : float
var maxSpeed : float
var iFramesDuration : float
var iFrames : float = 0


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
	
func process(delta) -> void:
	iFrames = max(0, iFrames - delta)

func damage(dmg : float) -> void:
	self.currentHealth = max(0, currentHealth - dmg)
	iFrames = iFramesDuration
	shader_handler.play("damage")
	if currentHealth <= 0:
		self.die()
func poiseDamage(poiseDmg : float) -> void:
	self.currentPoise = min(maxPoise, currentPoise+poiseDmg)
func heal(healAmount : float):
	self.currentHealth = min(maxHealth, currentHealth + healAmount)
func isInvincible() -> bool:
	return iFrames > 0
func isParrying() -> bool: # Abstract
	return false
func isBlocking() -> bool: # Abstract
	return false
func die():
	pass
