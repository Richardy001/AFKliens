extends Node2D

@onready var h_1 = %h1
@onready var h_2 = %h2
@onready var h_3 = %h3


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass


func _on_ship_hp_changed(hp):
	h_1.visible = hp >= 3
	h_2.visible = hp >= 2
	h_3.visible = hp >= 1

func _on_ad_banner_pressed():
	OS.shell_open("https://www.vivo.com.br")
