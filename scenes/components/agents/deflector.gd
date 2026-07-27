class_name Deflector
extends StaticBody2D

@export var activeTime: float = 0.3
@export var cooldownTime: float = 0.6
@export var collisionShape2D: CollisionShape2D
@export var collisionShape2D2: CollisionShape2D
@export var activeTimer: Timer
@export var cooldownTimer: Timer

func _ready() -> void:
	activeTimer.wait_time = activeTime
	cooldownTimer.wait_time = cooldownTime

func enable() -> void:
	if cooldownTimer.is_stopped() && activeTimer.is_stopped():
		activeTimer.start()
		collisionShape2D.disabled = false
		collisionShape2D2.disabled = false

func _on_active_timer_timeout() -> void:
	cooldownTimer.start()
	collisionShape2D.disabled = true
	collisionShape2D2.disabled = true
