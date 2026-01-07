extends Node2D
@onready var hurtbox: HurtBox = $hurtbox

const SPEED = 60
var direction = -1
@onready var wall_check: RayCast2D = $wallCheck
@onready var down_check: RayCast2D = $downCheck
@onready var animated_sprite: AnimatedSprite2D = $AnimatedSprite2D


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position.x += direction * SPEED * delta
	if wall_check.is_colliding() or not down_check.is_colliding():
		direction = -direction
		scale.x = -scale.x

func _on_area_2d_received_damage(damage: int) -> void:
	animated_sprite.play("damage")
	if hurtbox.health <= 0:
		queue_free()
