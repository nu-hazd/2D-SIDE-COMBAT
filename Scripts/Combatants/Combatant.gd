class_name Combatant
extends CharacterBody2D

@onready var shader_handler: AnimationPlayer = $ShaderHandler
@export var baseStats : StatsResource

var maxHealth : float
var currentHealth : float
var maxStamina : float
var currentStamina : float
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
	self.maxStamina = baseStats.maxStamina
	self.currentStamina = maxStamina
	self.physicalAttack = baseStats.physicalAttack
	self.physicalDefense = baseStats.physicalDefense
	self.magicalAttack = baseStats.magicalAttack
	self.magicalDefense = baseStats.magicalDefense
	self.maxPoise = baseStats.maxPoise
	self.currentPoise = 0
	self.maxSpeed = baseStats.maxSpeed
	self.iFramesDuration = baseStats.iFrameDuration
func process(delta):
	if iFrames > 0:
		iFrames -= delta
func damage(dmg : float):
	self.currentHealth -= dmg
	iFrames = iFramesDuration
	shader_handler.play("damage")
	if currentHealth <= 0:
		self.die()
func heal(healAmount : float):
	self.currentHealth += healAmount
func consumeStamina(staminaAmount : float):
	self.currentStamina = max(0,self.currentStamina-staminaAmount)
func grantStamina(staminaAmount : float):
	self.currentStamina = min(self.maxStamina,self.currentStamina+staminaAmount)

func isInvincible() -> bool:
	return iFrames > 0
func die():
	pass
func isParrying() -> bool:
	return false
func isBlocking() -> bool:
	return false
