extends Area2D

@onready var anim = $AnimatedSprite2D
@export var duration := 3.0

func _ready() -> void:
	anim.play()
	await get_tree().create_timer(duration).timeout
	queue_free()
