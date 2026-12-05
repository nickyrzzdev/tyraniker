extends CharacterBody2D


@export var limite_min := Vector2(8, 8)
@export var limite_max := Vector2(2568, 1592)
@export var velocidade: float = 50.0
@export var corrida: float = 90
@export var dano_machado := 10
@onready var sprite = $AnimatedSprite2D
var ultima_direcao := "baixo"
var atacando := false
@onready var luz: PointLight2D = $PointLight2D
@onready var som_ataque: AudioStreamPlayer = $som_ataque

func _ready() -> void:
	sprite.animation_finished.connect(_on_animacao_terminou)
	luz.visible = false
	GameState.noite_comecou.connect(_ao_anoitecer)
	GameState.dia_iniciado.connect(_ao_amanhecer)

func _physics_process(_delta: float) -> void:
	if Input.is_action_just_pressed("atacar") and GameState.tem_machado and not atacando:
		atacando = true
		sprite.play("ataque_" + ultima_direcao)
		som_ataque.play()
		for corpo in $area_ataque.get_overlapping_bodies():
			if corpo.is_in_group("inimigo"):
				corpo.receber_dano(dano_machado)

	if atacando:
		velocity = Vector2.ZERO
		move_and_slide()
		return

	var direcao := Input.get_vector("esquerda", "direita", "pra cima", "pra baixo")
	if Input.is_action_pressed("correr"):
		velocity = corrida * direcao
	else:
		velocity = velocidade * direcao
	move_and_slide()
	position = position.clamp(limite_min, limite_max)

	if direcao == Vector2.ZERO:
		sprite.play("parado_" + ultima_direcao) #toca a animacao de idle na direcaop que o player estiber
		return
	
	#na diafonal, vale o eixo que ele maiss se move
	if abs(direcao.x) > abs(direcao.y):
		if direcao.x > 0:
			ultima_direcao = "direita"
		else:
			ultima_direcao = "esquerda"
	else:
		if direcao.y > 0:
			ultima_direcao = "baixo"
		
		else:
			ultima_direcao = "cima"
	
	sprite.play("andando_"+ ultima_direcao)
	

func receber_dano(valor: int) -> void:
	GameState.alterar_sanidade(-valor) #perde sanidadeao recber dano
func _on_animacao_terminou() -> void:
	atacando = false
func _ao_anoitecer() -> void:
	luz.visible = true
func _ao_amanhecer() -> void:
	luz.visible = false
