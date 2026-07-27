class_name Emitter
extends Node2D

@export var projectile: PackedScene

func emit(target: Node, stats: ProjectileStats) -> void:
	var direction: Vector2 = (target.global_position - global_position).normalized()
	if projectile.can_instantiate():
		var projectileLoaded: Projectile = projectile.instantiate()
		projectileLoaded.global_position = global_position
		projectileLoaded.setup(stats, direction)
		Global.bullets.add_child(projectileLoaded)
