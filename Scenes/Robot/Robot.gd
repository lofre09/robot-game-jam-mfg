class_name  Robot


extends Area2D
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@export var BaseSpeed: float = 200

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


func _physics_process(delta: float) -> void:
	var move: float = Input.get_axis("ui_left","ui_right")
	if move != 0:
		animated_sprite_2d.play("running")
		animated_sprite_2d.flip_h = move < 0.0
	else:
		animated_sprite_2d.play("idle")
	position.x += move * delta * BaseSpeed
