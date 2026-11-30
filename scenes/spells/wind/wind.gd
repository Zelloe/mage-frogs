extends Area2D

@onready var anim = $AnimatedSprite2D

func _ready() -> void:
	anim.play()
