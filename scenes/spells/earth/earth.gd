
extends CharacterBody2D

@onready var sprite = $Sprite2D

@export var speed = 300
@export var spin_speed = 12.0
@export var bounces := 1

var direction: Vector2 = Vector2.RIGHT
var caster: Node2D


func _ready() -> void:
	velocity = direction.normalized() * speed

	if caster:
		add_collision_exception_with(caster)




func _physics_process(delta: float) -> void:
	sprite.rotation += spin_speed * sign(velocity.x) * delta

	var collision = move_and_collide(velocity * delta)

	if collision == null:
		return

	var body = collision.get_collider()

	if body.has_method("hit"):
		body.hit()
		queue_free()
		return

	var normal = collision.get_normal()

	# Colisão com chão ou teto
	if absf(normal.y) > absf(normal.x):
		velocity.y = -velocity.y

		# Afasta a pedra um pouco da superfície
		global_position += normal * 2.0
	else:
		# Colisão com parede lateral
		queue_free()
