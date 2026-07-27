class_name Player
extends Agent

@onready var deflector: Deflector = $Deflector
@onready var eyes: AnimatedSprite2D = $Eyes

func _ready() -> void:
	super._ready()
	Global.player = self

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Action"):
		deflector.enable()

func _physics_process(_delta: float) -> void:
	var directionToMouse: Vector2 = get_global_mouse_position() - global_position
	var angle: float = snapped(directionToMouse.normalized().angle(), 2 * PI / 4)
	eyes.position = Vector2.RIGHT.rotated(angle) * 8

	deflector.position = Vector2.RIGHT.rotated(angle) * 15
	deflector.rotation = angle
