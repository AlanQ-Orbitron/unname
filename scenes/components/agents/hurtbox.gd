class_name Hurtbox
extends Area2D

@export var isForeign: bool = false
signal damage(amount: float)

func _on_area_entered(area: Area2D) -> void:
	if !(area is HitBox):
		return
	if area.parentNode != null:
		if area.parentNode.isForeign != isForeign:
			emit_signal("damage", area.parentNode.damage)
			area.parentNode.queue_free()
	else:
		printerr("Null Hitbox Parent")
