class_name HurtBox
extends Area2D
signal received_damage(damage: int)

var hitboxCooldowns: Dictionary = {}

@export var health: int

func _ready() -> void:
	connect("area_entered", _on_area_entered)

func _on_area_entered(hitbox: HitBox) -> void:
	if hitbox != null:
		var currentTime = Time.get_unix_time_from_system()
		if hitbox.id in hitboxCooldowns and currentTime < hitboxCooldowns[hitbox.id]:
			print("no frame locks")
			return
		health -= hitbox.damage
		hitboxCooldowns[hitbox.id] = currentTime + hitbox.cooldown
		received_damage.emit(hitbox.damage)
