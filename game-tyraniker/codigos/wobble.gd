extends ColorRect

@export var efeito_zoado_minimo := 0.000
@export var efeito_zoado_maximo := 0.015

func _ready() -> void:
	GameState.sanidade_mudou.connect(_ao_mudar_sanidade)
	_ao_mudar_sanidade(GameState.sanidade)

func _ao_mudar_sanidade(valor: int) -> void:
	#0 com sanidade maxima 1 com sanidade em zero
	var perdida := 1.0 - float(valor) / GameState.SANIDADE_MAX
	var forca := lerpf(efeito_zoado_minimo, efeito_zoado_maximo, perdida) #o lerp faz o efeito ser gradativo, msm coisa quefiz nasbarricadas pra elas avermelharem qnd tao sendodestruidas
	material.set_shader_parameter("forca", forca)
