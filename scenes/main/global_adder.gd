extends Node2D

func _ready() -> void:
	if name == "Bullets":
		Global.bullets = self
	if name == "Enemys":
		Global.enemys = self
