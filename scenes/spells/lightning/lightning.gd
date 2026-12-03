extends CharacterBody2D

const SPARK_SCENE = preload("res://scenes/spells/lightning/spark.tscn")

@onready var sprite = $AnimatedSprite2D
@export var speed := 700.0
@export var spark_interval := 0.08
@export var spark_distance := 16.0
var direction: Vector2 = Vector2.RIGHT
var caster: Node2D
var spark_timer := 0.0

func _ready() -> void:
	velocity = direction.normalized() * speed
	sprite.flip_h = direction.x < 0
	sprite.play("default")
	if caster:
		add_collision_exception_with(caster)
	add_to_group("projectiles")
	$Hitbox.area_entered.connect(func(area): Projectiles.try_cancel(self, area))

func _physics_process(delta: float) -> void:
	spark_timer += delta
	if spark_timer >= spark_interval:
		spark_timer -= spark_interval
		create_spark(global_position - direction.normalized() * spark_distance)

	var collision := move_and_collide(velocity * delta)
	if not collision:
		return
	var body := collision.get_collider()
	if body.has_method("hit"):
		body.hit()
	queue_free()

func create_spark(spark_position: Vector2) -> void:
	var spark = SPARK_SCENE.instantiate()
	get_parent().add_child(spark)
	spark.global_position = spark_position
