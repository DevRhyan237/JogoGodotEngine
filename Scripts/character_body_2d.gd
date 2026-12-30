extends CharacterBody2D

var velocidade: float = 100.0
var ta_movendo: bool = false
var direcao: String = "none"
var ta_pulando: bool = false
var forca_pulo: float = 100.0
var gravidade: float = 200.0
var velocidade_pulo: float = 0.0
var posicao_y_inicial: float
var limite_minimo = Vector2(0, 0)
var limite_maximo = Vector2(1155, 646)

@onready var animacao: AnimatedSprite2D = $PlayerAnimação

func _ready() -> void:
	posicao_y_inicial = animacao.position.y

func _physics_process(delta: float) -> void:
	velocity.x = 0.0
	velocity.y = 0.0
	ta_movendo = false

# ==========================================
# MOVIMENTOS SIMPLES (N/S/L/O)
# ==========================================
	if Input.is_action_pressed("baixo"):
		velocity.y = velocidade
		ta_movendo = true
		direcao = "baixo"
	elif Input.is_action_pressed("cima"):
		velocity.y = -velocidade
		ta_movendo = true
		direcao = "cima"
	elif Input.is_action_pressed("esquerda"):
		velocity.x = -velocidade
		ta_movendo = true
		direcao = "esquerda"
	elif Input.is_action_pressed("direita"):
		velocity.x = velocidade
		ta_movendo = true
		direcao = "direita"
		
	# ==========================================
	# MOVIMENTOS DIAGONAIS
	# ==========================================
	if Input.is_action_pressed("cima") and Input.is_action_pressed("direita"):
		velocity.x = velocidade / 1.41
		velocity.y = -velocidade / 1.41
		ta_movendo = true
		direcao = "cima_direita"
	elif Input.is_action_pressed("cima") and Input.is_action_pressed("esquerda"):
		velocity.x = -velocidade / 1.41
		velocity.y = -velocidade / 1.41
		ta_movendo = true
		direcao = "cima_esquerda"
	elif Input.is_action_pressed("baixo") and Input.is_action_pressed("direita"):
		velocity.x = velocidade / 1.41
		velocity.y = velocidade / 1.41
		ta_movendo = true
		direcao = "baixo_direita"
	elif Input.is_action_pressed("baixo") and Input.is_action_pressed("esquerda"):
		velocity.x = -velocidade / 1.41
		velocity.y = velocidade / 1.41
		ta_movendo = true
		direcao = "baixo_esquerda"
	# ==========================================
	# PULO
	# ==========================================
	if not ta_pulando and Input.is_action_just_pressed("jump"):
		ta_pulando = true
		velocidade_pulo = forca_pulo
	if ta_pulando:
		animacao.position.y -= velocidade_pulo * delta
		velocidade_pulo -= gravidade * delta
		if animacao.position.y == posicao_y_inicial:
			animacao.position.y = posicao_y_inicial
			velocidade_pulo = 0.0
			ta_pulando = false
	
	move_and_slide()
	global_position = global_position.clamp(limite_minimo,limite_maximo)
	_animacoes(ta_movendo)

func _animacoes(ta_movendo: bool) -> void:
	if ta_movendo:
		if direcao == "direita":
			animacao.flip_h = false
			animacao.play("andando_lado")
		elif direcao == "esquerda":
			animacao.flip_h = true
			animacao.play("andando_lado")
		elif direcao == "cima":
			animacao.play("andando_costas")
		elif direcao == "baixo":
			animacao.play("andando_frente")
	else:
		if direcao == "direita" or direcao == "esquerda":
			animacao.play("idle_lado")
		elif direcao == "cima":
			animacao.play("idle_costas")
		elif direcao == "baixo":
			animacao.play("idle_frente")
