extends Node2D

const PRE_LAZER = preload("res://scenes/lazer.tscn")
var vida = 3
var vel = 60
@export var lazeres_node : NodePath
var lazeres

signal hp_changed(hp)

func _ready():
	if lazeres:
		lazeres = get_node(lazeres_node)
	else:
		lazeres = get_parent()
	pass 
	
func _process(delta):
	var dirX = 0
	var dirY = 0
	
	if Input.is_action_pressed("ui_left"):
		dirX += -1
	
	if Input.is_action_pressed("ui_right"):
		dirX += 1
	
	if Input.is_action_pressed("ui_up"):
		dirY += -1
	
	if Input.is_action_pressed("ui_down"):
		dirY += 1
	
	if Input.is_action_just_pressed("ui_accept"):
		if get_tree().get_nodes_in_group("lazeres").size() < 7:
			var lazer = PRE_LAZER.instantiate()
			lazeres.add_child(lazer)
			lazer.global_position = $blaster.global_position
	
	
	translate(Vector2(dirX, dirY) * vel * delta)
	
	global_position.x = clamp(global_position.x, 21, 139)
	global_position.y = clamp(global_position.y, 24, 266)


func _on_area_area_entered(area):
	vida +=-1
	hp_changed.emit(vida)
	if vida < 1:
		Score.score_atual_soma()
		visible = false
		set_process(false)
<<<<<<< Updated upstream
=======
		
		# ===== MOSTRAR ANÚNCIO =====
		Admobmanager.show_interstitial_on_death()
		
>>>>>>> Stashed changes
		get_tree().change_scene_to_file("res://scenes/Menu.tscn")
	
