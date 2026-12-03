extends Area2D

const ARENA_HALF_HEIGHT := 96.0

@onready var anim = $AnimatedSprite2D
@onready var screen_notifier = $VisibleOnScreenNotifier2D
@onready var collision_radius: float = $CollisionShape2D.shape.radius
@export var speed := 250.0
@export var amplitude := 50.0
@export var frequency := 3.0
var direction: Vector2 = Vector2.RIGHT
var caster: Node2D
var start_y: float
var wave_limit: float
var time := 0.0

func _ready() -> void:
	anim.play()
	anim.flip_h = direction.x < 0
	start_y = position.y
	wave_limit = ARENA_HALF_HEIGHT - collision_radius - 1.0
	add_to_group("projectiles")
	body_entered.connect(_on_body_entered)
	area_entered.connect(func(area): Projectiles.try_cancel(self, area))
	screen_notifier.screen_exited.connect(queue_free)

func _physics_process(delta: float) -> void:
	time += delta
	var previous_position := position
	position.x += speed * direction.x * delta
	# Quando a onda chegaria na parede de cima/baixo, ela desliza rente a ela
	position.y = clamp(start_y + amplitude * sin(time * frequency), -wave_limit, wave_limit)
	update_rotation(position - previous_position)

# Inclina o sprite na direção do movimento, sem deixar ele de cabeça pra baixo
func update_rotation(movement: Vector2):
	anim.rotation = atan2(movement.y, absf(movement.x)) * sign(direction.x)

func _on_body_entered(body):
	if body == caster:
		return
	if body.has_method("hit"):
		body.hit()
	queue_free()
