class_name FighterCharacter
extends CharacterBody2D

@onready var animated_sprite: AnimatedSprite2D = $FlipContainer/AnimatedSprite2D
@onready var animation_player: AnimationPlayer = $AnimationPlayer
@onready var flip_container: Node2D = $FlipContainer
@onready var hurtbox: HurtBox = $hurtbox

const SPEED = 130.0
const JUMP_VELOCITY = -300.0

var animating = false
@export var player_id: int = 0

func _ready() -> void:
	var mask = 1 << player_id
	hurtbox.collision_mask = 0b00000000 | mask
	var hitboxes: Array[Node] = find_children("*", "HitBox", true)
	for hitbox in hitboxes:
		if hitbox is HitBox:
			hitbox.collision_layer = 0b11111111 ^ mask

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump_%d" % player_id) and is_on_floor():
		velocity.y = JUMP_VELOCITY
	
	if not animating and Input.is_action_just_pressed("basic_attack_%d" % player_id):
		animation_player.play("basic_attack")
		animating = true
	if not animating and Input.is_action_just_pressed("special_attack_%d" % player_id):
		animation_player.play("special_attack")
		animating = true

	var direction := Input.get_axis("move_left_%d"  % player_id, "move_right_%d" % player_id)
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
	if not animating:
		if direction > 0:
			flip_container.scale.x  = -1
		elif direction < 0:
			flip_container.scale.x  = 1

	# apply animations
	if is_on_floor() and not animating:
		if direction == 0:
			animated_sprite.play("idle")
		else:
			animated_sprite.play("walk")

	move_and_slide()

const ATTACKS: Array = ["basic_attack", "special_attack"]
const DAMAGE = "damage"

func _on_animation_player_animation_finished(anim_name: StringName) -> void:
	if anim_name in ATTACKS or anim_name == DAMAGE:
		animation_player.play("RESET")
		animation_player.advance(0)
		animating = false

func _on_hurtbox_received_damage(damage: int) -> void:
	animation_player.play("damage")
	animating = true
	print(damage)
	if hurtbox.health <= 0:
		queue_free()
