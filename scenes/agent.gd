class_name Agent
extends CharacterBody2D

@export_category("Agent-Settings")
@export var stats: AgentStats
@export var collisionShape: Shape2D
@export var hitboxShape: Shape2D
@export var hurtboxShape: Shape2D

var health: Health
var movementController: Node
var hitbox: Node
var hurtbox: Node

var isStatic: bool = true

func _ready() -> void:
	health = stats.health.instantiate() if stats.health.can_instantiate() else null
	hitbox = stats.hitbox.instantiate() if stats.hitbox.can_instantiate() else null
	hurtbox = stats.hurtbox.instantiate() if stats.hurtbox.can_instantiate() else null
	if stats.movementController.can_instantiate():
		movementController = stats.movementController.instantiate()
		isStatic = false
