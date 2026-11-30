extends CharacterBody2D

@onready var sprite = $Sprite2D
@export var speed = 300
@export var spin_speed = 12.0
@export var bounces := 1
var direction: Vector2 = Vector2.RIGHT
var caster: Node2D

func _ready() -> void:
	velocity = direction * speed
	if caster:
		add_collision_exception_with(caster)

func _physics_process(delta: float) -> void:
	sprite.rotation += spin_speed * sign(velocity.x) * delta
	var collision := move_and_collide(velocity * delta)
	if not collision:
		return
	var body := collision.get_collider()
	if body.has_method("hit"):
		body.hit()
		queue_free()
	elif bounces > 0:
		bounces -= 1
		velocity = velocity.bounce(collision.get_normal())
	else:
		queue_free()
