extends Node

@onready var ambiente_dia: AudioStreamPlayer = $ambiente_dia
@onready var ambiente_noite: AudioStreamPlayer = $ambiente_noite

func _ready() -> void:
	GameState.noite_comecou.connect(_ao_anoitecer)
	GameState.dia_iniciado.connect(_ao_amanhecer)

func _ao_anoitecer() -> void:
	ambiente_dia.stop()
	ambiente_noite.play()

func _ao_amanhecer() -> void:
	ambiente_noite.stop()
	ambiente_dia.play()
