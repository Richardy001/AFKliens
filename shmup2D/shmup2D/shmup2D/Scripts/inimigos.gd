extends Node2D
const PRE_ASTEROID = preload("res://scenes/asteroid.tscn")
@export var nave : NodePath


func _ready():
	$spawn_timer.wait_time = randi_range(.2,.7)
	$spawn_timer.start()
	

func _process(delta):
	pass


func _on_spawn_timer_timeout():
	var ast = PRE_ASTEROID.instantiate()
	add_child(ast)
	ast.global_position = Vector2(randi_range(40,120),-60)
	restartTime()

func restartTime():
	$spawn_timer.wait_time = randi_range(.2,.7)
	$spawn_timer.start()
