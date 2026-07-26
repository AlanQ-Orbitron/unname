class_name MovementController
extends Node

@export var speed: float
@onready var nodeParent: CharacterBody2D = get_parent()
@onready var dash_cooldown: Timer = $DashCooldown
@onready var dash_active: Timer = $DashActive

var direction: Vector2 = Vector2.RIGHT
var dashValue: float = 0

func _ready() -> void:
	if nodeParent == null:
		printerr("Parent is Null")
		
func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Dash") && dash_cooldown.is_stopped() && dash_active.is_stopped():
		dashValue = 400
		dash_cooldown.start()
		dash_active.start()

func _physics_process(_delta: float) -> void:
	direction = Input.get_vector("Left","Right","Fowards","Backwards")
	
	nodeParent.velocity = direction * (speed + dashValue)
	
	nodeParent.move_and_slide()
	
func _on_dash_active_timeout() -> void:
	dashValue = 0
