extends Area2D

@onready var anim = $AnimatedSprite2D

func _ready() -> void:
	anim.play()
	await get_tree().create_timer(3.0).timeout
	queue_free()
