class_name Hurtbox
extends Area2D

@export var isForeign: bool = false
signal damage(amount: float)

func _on_area_entered(area: Area2D) -> void:
	if !(area is HitBox):
		return
	if area.parentNode == null:
		printerr("Null Hitbox Parent")
		
	else:
		if "isForeign" in area.parentNode:
			if area.parentNode.isForeign != isForeign:
				damage.emit(area.parentNode.damage)
				area.parentNode.call_deferred("queue_free")
		else:
			damage.emit(area.parentNode.damage)
