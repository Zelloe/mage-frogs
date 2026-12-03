extends CharacterBody2D

@onready var sprite = $Sprite2D
@export var speed := 300.0
@export var spin_speed := 12.0
@export var bounces := 1
var direction: Vector2 = Vector2.RIGHT
var caster: Node2D

func _ready() -> void:
	velocity = direction.normalized() * speed
	if caster:
		add_collision_exception_with(caster)
	add_to_group("projectiles")
	$Hitbox.area_entered.connect(func(area): Projectiles.try_cancel(self, area))

func _physics_process(delta: float) -> void:
	sprite.rotation += spin_speed * sign(velocity.x) * delta
	var collision := move_and_collide(velocity * delta)
	if not collision:
		return
	var body := collision.get_collider()
	if body.has_method("hit"):
		body.hit()
		queue_free()
		return

	# Ricocheteia no chão/teto enquanto ainda tiver ricochetes; parede lateral destrói
	var normal := collision.get_normal()
	if absf(normal.y) > absf(normal.x) and bounces > 0:
		bounces -= 1
		velocity.y = -velocity.y
		# Afasta a pedra um pouco da superfície
		global_position += normal * 2.0
	else:
		queue_free()
