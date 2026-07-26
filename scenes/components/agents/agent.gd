class_name Agent
extends CharacterBody2D

@export var stats: AgentStats
@export_category("Agent-Components")
@export var collisionBox: CollisionShape2D
@export var health: Health
@export var hitbox: Node
@export var hurtbox: Hurtbox
@export var movementController: MovementController

var isStatic: bool = true

func _ready() -> void:
	if stats == null:
		printerr("Null Agent Stats")
		return
	if health != null:
		health.maxValue = stats.maxHealth
		health.totalValue = stats.health
		if hurtbox != null:
			hurtbox.damage.connect(health.damage)
