extends Control

@onready var pontuacao: Label = $TextureRect/Pontuacao as Label


func _ready():
	pontuacao.text = str("%03d" % Score.score)

func _process(delta):
	pontuacao.text = str("%03d" % Score.score)
