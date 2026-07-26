class_name Player
extends Agent

@onready var deflector: Deflector = $Deflector

func _ready() -> void:
	Global.player = self

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("Action"):
		deflector.enable()
