extends Node2D

var chosen = 0
@onready var velY = randi_range(30,200)
@onready var velX = randi_range(-100, 100)
func _ready():
	randomize()
	for a in $asteroids.get_children():
		a.visible = false
		
	chosen = (randi() % $asteroids.get_child_count()) + 1
	
	var node = get_node("asteroids/Asteroid-" + str(chosen))
	node.visible = true
	$area/shape.shape.radius = node.texture.get_width()/2
func _process(delta):
	translate(Vector2(velX,velY)*delta)
	if global_position.x > 200:
		global_position.x = -40
	if global_position.x < -40:
		global_position.x = 200


func _on_area_area_entered(area):
	queue_free()
