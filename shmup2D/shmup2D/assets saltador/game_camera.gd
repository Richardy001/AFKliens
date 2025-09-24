extends Camera2D

@export var target: Node2D
@export var speed: float = 30

func _physics_process(delta):
	if target != null:
		var target_position = target.global_position
		global_position = global_position.lerp(target_position, 1.0 - exp(-delta * speed))
