class_name Enemy
extends Agent

@export var emitter: Emitter
@export var BulletStats: ProjectileStats
@export var damage: int = 1
@onready var enemy_controller: EnemyController = $EnemyController

func _on_timer_timeout() -> void:
	emitter.emit(Global.player, BulletStats)

func _on_health_reached_zero() -> void:
	queue_free()
