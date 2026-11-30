extends Area2D

const ARENA_HALF_HEIGHT := 160.0

@onready var anim = $AnimatedSprite2D
@onready var screen_notifier = $VisibleOnScreenNotifier2D
@onready var collision_radius: float = $CollisionShape2D.shape.radius
@export var speed := 250.0
@export var amplitude := 50.0
@export var frequency := 3.0
var direction: Vector2 = Vector2.RIGHT
var caster: Node2D
var start_y: float
var time := 0.0

func _ready() -> void:
	anim.play()
	anim.flip_h = direction.x < 0
	# Puxa a linha central pra dentro só o necessário pra onda não bater nas paredes
	var wave_limit := ARENA_HALF_HEIGHT - amplitude - collision_radius
	start_y = clamp(position.y, -wave_limit, wave_limit)
	position.y = start_y
	update_rotation()
	body_entered.connect(_on_body_entered)
	screen_notifier.screen_exited.connect(queue_free)

func _physics_process(delta: float) -> void:
	time += delta
	position.x += speed * direction.x * delta
	position.y = start_y + amplitude * sin(time * frequency)
	update_rotation()

# Inclina o sprite na direção da curva, sem deixar ele de cabeça pra baixo
func update_rotation():
	var vertical_speed := amplitude * frequency * cos(time * frequency)
	anim.rotation = atan2(vertical_speed, speed) * sign(direction.x)

func _on_body_entered(body):
	if body == caster:
		return
	if body.has_method("hit"):
		body.hit()
	queue_free()
