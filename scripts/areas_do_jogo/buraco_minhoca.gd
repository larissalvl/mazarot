extends Node2D

@export var alfa_maximo := 0.6
var nave = null
var aberto := false

@onready var raio = $zonaEfeito/CollisionShape2D.shape.radius
@onready var cor = $filtroRoxo/cor

func _ready():
	$zonaEfeito.body_entered.connect(_on_body_entered)
	$zonaEfeito.body_exited.connect(_on_body_exited)
	$nucleo.body_entered.connect(_on_nucleo_entered)
	esconder()

#buraco começa invisível e sem detectar a nave (continua no grupo "buraco")
func esconder():
	$imagem.visible = false
	$filtroRoxo.visible = false
	$zonaEfeito.set_deferred("monitoring", false)
	$nucleo.set_deferred("monitoring", false)

#chamada pelo planeta Netuno depois que o jogador lê o pop-up da passagem
func aparecer():
	if aberto:
		return
	aberto = true
	$imagem.visible = true
	$filtroRoxo.visible = true
	$zonaEfeito.set_deferred("monitoring", true)
	$nucleo.set_deferred("monitoring", true)

func _process(_delta):
	if nave == null:
		return
	var distancia = global_position.distance_to(nave.global_position)
	var intensidade = clamp(1.0 - distancia / raio, 0.0, 1.0)
	cor.color.a = intensidade * alfa_maximo

func _on_body_entered(body):
	if body.is_in_group("nave"):
		nave = body

func _on_body_exited(body):
	#se a nave já venceu (vivo = false), a colisão foi desligada de propósito: mantém o filtro
	if body.is_in_group("nave") and body.vivo:
		nave = null
		cor.color.a = 0.0

func _on_nucleo_entered(body):
	if body.is_in_group("nave"):
		body.vencer()
