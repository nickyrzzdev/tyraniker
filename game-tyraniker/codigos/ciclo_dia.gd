extends CanvasModulate

@export var duracao_dia := 120
@export var duracao_noite := 120
@export var cor_noite := Color(0.22, 0.122, 0.472, 1.0)
@onready var timer_dia: Timer = $timer_dia
@onready var paleta: ColorRect = $"../efeito_tela/paleta"

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	timer_dia.one_shot = true #o timer dispara so uma vez
	timer_dia.wait_time = duracao_dia
	timer_dia.timeout.connect(_ao_acabar_tempo)
	timer_dia.start()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	var progresso = 1 - timer_dia.time_left / duracao_dia
	if GameState.eh_noite:
		progresso = 1
	color = Color.WHITE.lerp(cor_noite, progresso) #lerp mistura duas cores e escurece a tela gradualmnete
	paleta.material.set_shader_parameter("tom", Vector3(color.r, color.g, color.b))

func _ao_acabar_tempo() -> void:
	if GameState.eh_noite:
		_ao_amanhecer()
	else:
		_ao_anoitecer()


func _ao_anoitecer() -> void:
	GameState.iniciar_noite()
	timer_dia.wait_time = duracao_noite
	timer_dia.start()

func _ao_amanhecer() -> void:
	if GameState.noite_atual >= GameState.NOITES_TOTAL:
		GameState.terminar(true)
		return
	GameState.iniciar_dia()
	timer_dia.wait_time = duracao_dia
	timer_dia.start()
