extends Node

#sinais pra cada item e a sanidadw (e do timer do dia)
signal madeira_mudou(valor: int)
signal sal_mudou(valor: int)
signal machado_obtido
signal sanidade_mudou(valor: int)
signal noite_comecou
signal jogo_terminou(venceu: bool)
signal dia_iniciado

#a sanidade do prota vai de 0 a 100
const SANIDADE_MAX := 100
const NOITES_TOTAL := 3

#inicializacao dos items e da sanidade que comeca em 100 (e do signal da noite)
var madeira := 0
var sal := 0
var tem_machado := false
var sanidade := SANIDADE_MAX
var eh_noite := false
var terminou := false
var noite_atual := 0

func adicionar_item(tipo: Item.Tipo) -> void:
	#match funciona da mesma forma que o match case de python
	match tipo:
		Item.Tipo.madeira:
			madeira += 1
			madeira_mudou.emit(madeira)
		Item.Tipo.sal:
			sal += 1
			sal_mudou.emit(sal)
		Item.Tipo.machado:
			tem_machado = true
			machado_obtido.emit()
	
func gastar_madeira(quantidade: int) -> bool: #usa pra consertar a barricada
	if madeira < quantidade:
		return false
	madeira -= quantidade
	madeira_mudou.emit(madeira)
	return true

func alterar_sanidade(valor: int) -> void:
	# clampi impede que passe de 100 ou fique abaixo dw 0
	sanidade = clampi(sanidade + valor, 0, SANIDADE_MAX)
	sanidade_mudou.emit(sanidade)
	if sanidade <= 0:
		terminar(false)
	
func gastar_sal(quantidade: int) -> bool:
	if sal < quantidade:
		return false
	sal -= quantidade
	sal_mudou.emit(sal)
	return true
	
func terminar(venceu: bool) -> void:
	if terminou:
		return
	terminou = true
	jogo_terminou.emit(venceu)

func resetar() -> void: #o gamestate eh autoload se nao resetar os valores ficam o mesmo quando clicar pra jogar dnv
	madeira = 0
	sal = 0
	tem_machado = false
	sanidade = SANIDADE_MAX
	eh_noite = false
	terminou = false
	noite_atual = 0

func iniciar_noite() -> void:
	eh_noite = true #se for de noite
	noite_atual += 1 #conta as noites que se passam
	noite_comecou.emit() #emite sinal diznedo qie a noite comecou

func iniciar_dia() -> void:
	eh_noite = false #se nao for de noite 
	dia_iniciado.emit() #sinal pra inciar o dia
