class_name Projectile
extends CharacterBody2D

@export var stats: ProjectileStats

var isForeign: bool = true
var speed: float
var lifespan: float
var damage: float
var direction: Vector2 = Vector2.RIGHT

func _init(stats: ProjectileStats = null, direction: Vector2 = Vector2.RIGHT) -> void:
	self.stats = stats
	self.direction = direction

func _ready() -> void:
	if stats == null:
		printerr("Null Projectile Stats")
		return
	isForeign = stats.isForeign
	speed = stats.speed
	lifespan = stats.lifespan
	damage = stats.damage
