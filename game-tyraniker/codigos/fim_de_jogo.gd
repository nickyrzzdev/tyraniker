#codigo feito com auxilio de i.a (apenas como instrutora/professora)

extends CanvasLayer

@onready var titulo: Label = $fundo/caixa/titulo
@onready var botao: Button = $fundo/caixa/botao

func _ready() -> void:
	hide() #esconde o canvaslayer pq senao aparece durante o jogo
	GameState.jogo_terminou.connect(_ao_terminar)
	botao.pressed.connect(_ao_apertar_botao)

func _ao_terminar(venceu: bool) -> void:
	if venceu:
		titulo.text = "Você sobreviveu, agora alguém vem te resgatar...ou não"
	else:
		titulo.text = "As criaturas te dilaceraram. :O"
	show()
	get_tree().paused = true

func _ao_apertar_botao() -> void:
	get_tree().paused = false
	GameState.resetar()
	get_tree().reload_current_scene()
