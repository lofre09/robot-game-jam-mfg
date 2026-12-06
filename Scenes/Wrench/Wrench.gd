class_name Hazard


extends Area2D


const WrenchSpeed: float = 200
const RotationSpeed: float = 8
const BorderGap: float = 50


@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var sprite_2d: Sprite2D = $Sprite2D

var rotation_speed = RotationSpeed

func _ready() -> void:
	if randf() < 0.5: rotation_speed *= -1
	position.x=randf_range(
		get_viewport_rect().position.x + BorderGap,
		get_viewport_rect().end.x - BorderGap
	)
	position.y = get_viewport_rect().position.y - BorderGap

func _process(delta: float) -> void:
	sprite_2d.rotate(delta * rotation_speed)
	collision_shape_2d.rotate(delta * rotation_speed)

func _physics_process(delta: float) -> void:
	move_local_y(delta * WrenchSpeed)


func check_off_screen() -> void:
	if get_viewport_rect().end.y < position.y:	
		pass
