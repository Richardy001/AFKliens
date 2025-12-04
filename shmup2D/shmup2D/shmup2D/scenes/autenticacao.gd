extends Control

func _ready():
	Firebase.Auth.login_succeeded.connect(_on_login_succeeded)
	Firebase.Auth.signup_succeeded.connect(_on_signup_succeeded)
	Firebase.Auth.login_failed.connect(_on_login_failed)
	Firebase.Auth.signup_failed.connect(_on_signup_failed)
	
	if Firebase.Auth.check_auth_file():
		get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _process(delta):
	pass

func _on_button_pressed() -> void:
	var email = $VBoxContainer/LineEdit.text
	var password = $VBoxContainer/LineEdit2.text
	Firebase.Auth.login_with_email_and_password(email, password)


func _on_button_2_pressed() -> void:
	var email = $VBoxContainer/LineEdit.text
	var password = $VBoxContainer/LineEdit2.text
	Firebase.Auth.signup_with_email_and_password(email, password)


func _on_login_succeeded(auth):
	print(auth)
	$VBoxContainer/Label.text = "Ta funcionando"
	Firebase.Auth.save_auth(auth)
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _on_signup_succeeded(auth):
	print(auth)
	$VBoxContainer/Label.text = "Email cadastrado com sucesso!"
	Firebase.Auth.save_auth(auth)
	get_tree().change_scene_to_file("res://scenes/Menu.tscn")

func _on_login_failed(error_code, message):
	print(error_code, message)
	$VBoxContainer/Label.text = "Email ou senha invalido!"

func _on_signup_failed(error_code, message):
	print(error_code, message)
	$VBoxContainer/Label.text = "Falha ao cadastrar o email!"
