class_name HitBox
extends Area2D

static var idCounter: int = 0
var id: int
@export var damage: int = 1 : set = set_damage, get = get_damage
@export var cooldown: float = .5

func _ready() -> void:
	id = idCounter
	idCounter += 1

func set_damage(value: int) -> void:
	damage = value
	
func get_damage() -> int:
	return damage
