class_name Health
extends Node

@export var maxValue: float
@export var canOverflow: bool = false
@export var canUnderflow: bool = false

signal takeDamage(amount: float)
signal reachedZero
signal reachedMax

var totalValue: float = 0

func damage(amount: float) -> void:
	totalValue -= amount
	if !canOverflow && totalValue > maxValue:
		totalValue = maxValue
		reachedMax.emit()
	if !canUnderflow && totalValue < 0:
		totalValue = 0
		reachedZero.emit()

func heal(amount: float) -> void:
	damage(-amount)

func get_percent() -> float:
	return totalValue / maxValue
