extends Control

@onready var opcoes: VBoxContainer = $opcoes
@onready var creditos: Control = $creditos

func _ready() -> void:
	creditos.hide()
	$opcoes/jogar.pressed.connect(aperta_jogar)
	$opcoes/creditos.pressed.connect(aperta_creditos)
	$opcoes/sair.pressed.connect(aperta_sair)
	$creditos/voltar.pressed.connect(aperta_voltar)

func aperta_jogar() -> void:
	get_tree().change_scene_to_file("res://cenas/mapa.tscn")

func aperta_sair() -> void:
	get_tree().quit()
func aperta_creditos() -> void:
	opcoes.hide()
	creditos.show()
func aperta_voltar() -> void:
	opcoes.show()
	creditos.hide()
