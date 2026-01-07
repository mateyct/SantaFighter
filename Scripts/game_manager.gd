class_name GameManager
extends Node

const SantaScene: PackedScene = preload("res://Scenes/santa.tscn")
const ElfScene: PackedScene = preload("res://Scenes/elf.tscn")
const HealthBar: PackedScene = preload("res://Scenes/health_bar.tscn")

@onready var health_bars: Node = $"../HealthBars"

var santaInstance: FighterCharacter
var elfInstance : FighterCharacter

const hpLocs := [
	Vector2(-180, -200),
	Vector2(180, -200)
]

func _ready() -> void:
	call_deferred("spawn_fighters")

func spawn_fighters():
	santaInstance = SantaScene.instantiate()
	santaInstance.player_id = 0
	santaInstance.position = Vector2(-43, -62)
	
	
	elfInstance = ElfScene.instantiate()
	elfInstance.player_id = 1
	elfInstance.position = Vector2(47, -62)
	
	var parent = get_parent()
	parent.add_child(santaInstance)
	parent.add_child(elfInstance)

	var santaHPNode: Node2D = HealthBar.instantiate()
	santaHPNode.position = hpLocs[0]
	var santaHP: ProgressBar = santaHPNode.find_child("HealthBar")
	santaHP.value = santaInstance.hurtbox.health
	santaInstance.hurtbox.received_damage.connect(generate_damage_helper(santaHP))
	
	var elfHPNode: Node2D = HealthBar.instantiate()
	elfHPNode.position = hpLocs[1]
	var elfHP: ProgressBar = elfHPNode.find_child("HealthBar")
	elfHP.value = elfInstance.hurtbox.health
	elfInstance.hurtbox.received_damage.connect(generate_damage_helper(elfHP))
	
	health_bars.add_child(santaHPNode)
	health_bars.add_child(elfHPNode)

func generate_damage_helper(hpBar: ProgressBar) -> Callable:
	var handler = func handle_damage(damage: int):
		hpBar.value -= damage
	return handler
