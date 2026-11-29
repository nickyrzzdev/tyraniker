extends Area2D

@export var recuperacao := 2
@export var intervalo := 1.0
@onready var timer: Timer = $timer_recupera_sanidade

func _ready() -> void:
	body_entered.connect(_ao_entrar)
	body_exited.connect(_ao_sair)
	timer.wait_time = intervalo
	timer.timeout.connect(_ao_tempo_acabar)
func _ao_entrar(corpo: Node2D) -> void:
	if corpo.is_in_group("jogador"): #se o jogador entra na area o timer comeca
		timer.start()
func _ao_tempo_acabar() -> void:
	GameState.alterar_sanidade(recuperacao)
func _ao_sair(corpo: Node2D) -> void:
	if corpo.is_in_group("jogador"):
		timer.stop() #se o jogador sai da area o timer para
