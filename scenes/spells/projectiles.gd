class_name Projectiles

# Projéteis se anulam entre si e também removem obstáculos ao atingir um deles.
# A área pode ser o próprio projétil (fogo, água) ou a Hitbox dele (pedra, raio)
static func try_cancel(projectile: Node, area: Area2D) -> void:
	if area.is_in_group("obstacles"):
		area.queue_free()
		projectile.queue_free()
		return

	var other: Node = area if area.is_in_group("projectiles") else area.get_parent()
	if not other.is_in_group("projectiles") or other.caster == projectile.caster:
		return
	other.queue_free()
	projectile.queue_free()
