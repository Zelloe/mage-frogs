
extends CharacterBody2D

@onready var sprite = $AnimatedSprite2D

@export var speed := 700.0
@export var spark_interval := 0.08

var direction: Vector2 = Vector2.RIGHT
var caster: Node2D
var spark_timer := 0.0

const SPARKS_SCENE = preload("res://scenes/spells/lightning/spark.tscn")


func _ready() -> void:
	velocity = direction.normalized() * speed
	sprite.play("default")

	if caster:
		add_collision_exception_with(caster)


func _physics_process(delta: float) -> void:
	var previous_position = global_position

	var collision = move_and_collide(velocity * delta)

	spark_timer += delta

	if spark_timer >= spark_interval:
		spark_timer = 0.0
		create_spark(previous_position)

	if collision == null:
		return

	var body = collision.get_collider()

	if body.has_method("hit"):
		body.hit()

	queue_free()


func create_spark(position: Vector2) -> void:
	var spark = SPARKS_SCENE.instantiate()
	get_tree().current_scene.add_child(spark)
	spark.global_position = position
