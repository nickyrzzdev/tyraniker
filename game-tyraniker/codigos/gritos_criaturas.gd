extends Node
#export e mt bom pq ele permite alterar os valores pelo inspetor para testes e etc
@export var perda_sanidade := 5
@export var intervalo := 10.0
@onready var timer: Timer = $timer_grito
@onready var grito: AudioStreamPlayer = $gritos

func _ready() -> void:
	timer.wait_time = intervalo #tempo de espera
	timer.timeout.connect(_ao_tempo_acabar)
	GameState.noite_comecou.connect(_ao_anoitecer) #os gritos ficam parados o dia todo e so comeca quando o ciclo_dia avisa que fficou de noite
	GameState.dia_iniciado.connect(_ao_amanhecer)

func _ao_anoitecer() -> void:
	timer.start()

func _ao_amanhecer() -> void:
	timer.stop()



func _ao_tempo_acabar() -> void:
	grito.play() #toca os grito a cada vez que o timer dispara
	GameState.alterar_sanidade(-perda_sanidade)
	#aleterar_sanidade soma oq recebe entso p perder sanidade o valor eh negativo pro radio eh positivo
