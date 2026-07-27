class_name Bullet
extends Projectile

@export var collider: Collider
@export var maxBounce: int = 7
@onready var texture: AnimatedSprite2D = $Texture
var bounceCount: int

func _physics_process(delta: float) -> void:
	velocity = speed * direction
	
	collider.target_position = speed * direction * delta
	collider.force_shapecast_update()
	
	if collider.is_colliding():
		if collider.get_collider(0) is Deflector:
			isForeign = false
			texture.frame = 0
		else:
			isForeign = true
			texture.frame = 1
		var normal: Vector2 = collider.get_collision_normal(0)
		direction = direction.bounce(normal)
		velocity = velocity.bounce(normal)
		bounceCount += 1
	
	if bounceCount >= maxBounce:
		queue_free()
	
	move_and_slide()
