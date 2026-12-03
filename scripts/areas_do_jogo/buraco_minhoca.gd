extends Node2D

@export var alfa_maximo := 0.6
var nave = null

@onready var raio = $zonaEfeito/CollisionShape2D.shape.radius
@onready var cor = $filtroRoxo/cor

func _ready():
	$zonaEfeito.body_entered.connect(_on_body_entered)
	$zonaEfeito.body_exited.connect(_on_body_exited)
	$nucleo.body_entered.connect(_on_nucleo_entered)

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
	if body.is_in_group("nave"):
		nave = null
		cor.color.a = 0.0

func _on_nucleo_entered(body):
	if body.is_in_group("nave"):
		EstadoJogo.causa_telafinal = "vitoria"
		body.vencer()
