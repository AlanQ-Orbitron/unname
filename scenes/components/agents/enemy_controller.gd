class_name EnemyController
extends NavigationAgent2D

@export var speed: float
@export var stop_distance: float = 50.0
@onready var nodeParent: CharacterBody2D = get_parent()

var direction: Vector2 = Vector2.RIGHT

func _ready() -> void:
	if nodeParent == null:
		printerr("Parent is Null")

func _physics_process(_delta: float) -> void:
	if nodeParent == null:
		printerr("Parent is Null")
		return
	var distance: float = nodeParent.global_position.distance_to(Global.player.global_position)
	if distance <= stop_distance:
		nodeParent.velocity = Vector2.ZERO
		nodeParent.move_and_slide()
		return
	
	if is_navigation_finished():
		nodeParent.velocity = Vector2.ZERO
		nodeParent.move_and_slide()
		return
	direction = nodeParent.to_local(get_next_path_position()).normalized()
	nodeParent.velocity = direction * speed
	nodeParent.move_and_slide()

func generatePath() -> void:
	target_position = Global.player.global_position
