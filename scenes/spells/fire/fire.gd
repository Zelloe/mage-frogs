extends Area2D

@onready var anim = $AnimatedSprite2D
@onready var screen_notifier = $VisibleOnScreenNotifier2D
@export var speed := 350.0
@export var spin_speed := 10.0
var direction: Vector2 = Vector2.RIGHT
var caster: Node2D

func _ready() -> void:
	anim.play()
	anim.flip_h = direction.x < 0
	add_to_group("projectiles")
	body_entered.connect(_on_body_entered)
	area_entered.connect(func(area): Projectiles.try_cancel(self, area))
	screen_notifier.screen_exited.connect(queue_free)

func _physics_process(delta: float) -> void:
	position += speed * direction * delta
	anim.rotation += spin_speed * sign(direction.x) * delta

func _on_body_entered(body):
	if body == caster:
		return
	if body.has_method("hit"):
		body.hit()
	queue_free()
