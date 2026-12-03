extends CharacterBody2D

const FIRE_SCENE = preload("res://scenes/spells/fire/fire.tscn")
const WATER_SCENE = preload("res://scenes/spells/water/water.tscn")
const EARTH_SCENE = preload("res://scenes/spells/earth/earth.tscn")
const WIND_SCENE = preload("res://scenes/spells/wind/wind.tscn")
const LIGHTNING_SCENE = preload("res://scenes/spells/lightning/lightning.tscn")

signal died(player_id: int)

@onready var anim = $AnimatedSprite2D
@export var max_speed := 300.0
@export var acceleration := 1500.0
@export var friction := 1800.0
@export var side := 1
@export var power_manager: PowerManager
@export var character_frames: SpriteFrames
@export var spawn_distance := 24.0
@export var earth_min_angle := 15.0
@export var earth_max_angle := 45.0
@export var earth_aim_speed := 40.0
@export var aim_line_length := 40.0
@export var aim_line_color := Color(1, 1, 1, 0.6)
@export var death_duration := 0.4
var player_id: int
var action_up: String
var action_down: String
var action_attack: String
var shield: Node2D
var is_aiming := false
var earth_angle := 0.0
var is_dead := false

func _ready():
	if character_frames:
		anim.sprite_frames = character_frames
	anim.play()
	anim.animation_finished.connect(_on_animation_finished)
	anim.flip_h = side < 0
	if side > 0:
		player_id = 1
		action_up = "p1_up"
		action_down = "p1_down"
		action_attack = "p1_action"
	else:
		player_id = 2
		action_up = "p2_up"
		action_down = "p2_down"
		action_attack = "p2_action"

func _physics_process(delta: float) -> void:
	var direction := Input.get_axis(action_up, action_down)
	var target_velocity := direction * max_speed
	var rate := acceleration if direction != 0.0 else friction
	velocity.y = move_toward(velocity.y, target_velocity, rate * delta)
	move_and_slide()
	position.y = clamp(position.y, -100, 80)

	if is_aiming:
		aim_earth(delta)
	elif Input.is_action_just_pressed(action_attack):
		attack()

func attack():
	var power := power_manager.next_power(player_id)
	if power == "earth":
		# A pedra não sai na hora: o ângulo abre enquanto o botão fica segurado
		is_aiming = true
		earth_angle = earth_min_angle
		queue_redraw()
		return
	use_power(power)

func aim_earth(delta: float):
	if Input.is_action_pressed(action_attack):
		earth_angle = min(earth_angle + earth_aim_speed * delta, earth_max_angle)
		queue_redraw()
		return
	is_aiming = false
	queue_redraw()
	use_power("earth")

func use_power(power: String):
	if power == "" or not cast(power):
		return
	power_manager.consume_power(player_id, power)
	if anim.sprite_frames.has_animation("attack"):
		anim.play("attack")

func _on_animation_finished() -> void:
	if anim.animation == "attack":
		anim.play("default")

func cast(power: String) -> bool:
	var forward := Vector2(side, 0)
	match power:
		"fire":
			spawn_projectile(FIRE_SCENE, forward)
		"water":
			spawn_projectile(WATER_SCENE, forward)
		"earth":
			# Duas pedras saindo em ângulos espelhados, um pra cima e outro pra baixo
			var angle := deg_to_rad(earth_angle)
			spawn_projectile(EARTH_SCENE, forward.rotated(angle))
			spawn_projectile(EARTH_SCENE, forward.rotated(-angle))
		"lightning":
			spawn_projectile(LIGHTNING_SCENE, forward)
		"wind":
			# Não acumula escudos: sem gastar o poder se já tiver um
			if has_shield():
				return false
			shield = WIND_SCENE.instantiate()
			add_child(shield)
		_:
			return false
	return true

func spawn_projectile(scene: PackedScene, dir: Vector2):
	var projectile = scene.instantiate()
	projectile.caster = self
	projectile.direction = dir
	projectile.position = position + Vector2(side * spawn_distance, 0)
	get_parent().add_child(projectile)

func _draw():
	if not is_aiming:
		return
	var forward := Vector2(side, 0) * aim_line_length
	var angle := deg_to_rad(earth_angle)
	draw_line(Vector2.ZERO, forward.rotated(angle), aim_line_color, 1.0)
	draw_line(Vector2.ZERO, forward.rotated(-angle), aim_line_color, 1.0)

# O vento some sozinho depois de um tempo, então a referência pode ter ficado inválida
func has_shield() -> bool:
	return is_instance_valid(shield) and not shield.is_queued_for_deletion()

func hit():
	if is_dead:
		return
	if has_shield():
		shield.queue_free()
		shield = null
		return
	die()

func die():
	is_dead = true
	is_aiming = false
	queue_redraw()
	set_physics_process(false)
	$CollisionShape2D.set_deferred("disabled", true)
	died.emit(player_id)
	# Pisca em branco e encolhe sumindo
	var tween := create_tween()
	tween.tween_property(anim, "modulate", Color(4, 4, 4), death_duration * 0.25)
	tween.tween_property(anim, "modulate", Color(1, 1, 1, 0), death_duration * 0.75)
	tween.parallel().tween_property(anim, "scale", Vector2(1.5, 0.2), death_duration * 0.75)
	tween.tween_callback(queue_free)
