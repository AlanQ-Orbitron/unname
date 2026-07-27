extends Node2D

@export var enemyScene: PackedScene
@export var maxEnemys: int
@export var spawn_distance_min: float = 300.0
@export var spawn_distance_max: float = 500.0
@onready var spawning_cooldown: Timer = $SpawningCooldown

func _ready() -> void:
	Global.enemys = self
	

func spawnEnemy() -> void:
	if get_child_count() - 1 >= maxEnemys:
		return
	var angle: float = randf() * TAU
	var distance: float = randf_range(spawn_distance_min, spawn_distance_max)

	var offset: Vector2 = Vector2(cos(angle), sin(angle)) * distance
	var spawnPosition: Vector2 = Global.player.global_position + offset

	var enemyLoaded: Enemy = enemyScene.instantiate()
	enemyLoaded.global_position = spawnPosition
	add_child(enemyLoaded)
