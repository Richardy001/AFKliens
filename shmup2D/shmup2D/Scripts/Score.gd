extends Node

var score := 0
var Highscore := 0

var database_url := "https://afkliens-5260d-default-rtdb.firebaseio.com"

func _ready():
	print(Highscore)
	carregar_score()
	
func _process(delta: float) -> void:
	pass

func score_atual_soma() -> void:
	score += 1
	if score > Highscore:
		Highscore = score
		salvar_score(Highscore)
		print(Highscore)

func salvar_score(value: int):
	var req := HTTPRequest.new()
	add_child(req)
	req.request_completed.connect(Busca)
	var url = "%s/score.json" %database_url
	var headers = ["Content-Type: application/json"]
	req.request(url, headers, HTTPClient.METHOD_PUT, JSON.stringify(value))
	
func carregar_score():
	var req := HTTPRequest.new()
	add_child(req)
	req.request_completed.connect(Busca)
	var url = "%s/score.json" %database_url
	req.request(url, [], HTTPClient.METHOD_GET)
	
func Busca(result, response_code, headers, body):
	if response_code == 200:
		var response_text = body.get_string_from_utf8()
		var parsed = JSON.parse_string(response_text)
		if parsed == null:
			Highscore = 0
			salvar_score(Highscore)
			print("Highscore 0")
		else:
			Highscore = parsed
			print("Highscore: ", Highscore)
	else:
		push_error("Erro HTTP %s ao comunicar com o firebase" % response_code)
		
