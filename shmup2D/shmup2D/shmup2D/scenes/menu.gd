extends Control

@onready var botoes_menu: VBoxContainer = $Botoes_Menu
@onready var opcoes: Button = $Botoes_Menu/Opcaos
@onready var sair: Button = $Botoes_Menu/Sair
@onready var começar: Button = $Botoes_Menu/Começar
@onready var opcoes_menu: Panel = $Opcoes_menu
@onready var voltar: Button = $Opcoes_menu/Voltar


func _ready():
	botoes_menu.visible = true
	opcoes_menu.visible = false
	
func _process(delta):
	pass
	

func _on_começar_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/game.tscn")



func _on_opcoes_pressed() -> void:
	botoes_menu.visible = false
	opcoes_menu.visible = true


func _on_sair_pressed() -> void:
	get_tree().quit()


func _on_voltar_pressed() -> void:
	_ready()

func _on_logout_pressed() -> void:
	Firebase.Auth.logout()
	get_tree().change_scene_to_file("res://scenes/autenticacao.tscn")
