extends CharacterBody2D

#velocidade de nave
var vel_nave_base = 350
var vel_nave_rapida = 700
var vel_nave_atual = vel_nave_base
var vel_angular_base = PI/2
var vel_angular_atual = vel_angular_base

#vida da nave
var vida_maxima := 1000.0
var vida_atual := vida_maxima
var vivo := true
signal vida_mudou

var cena_explosao = preload("res://cenas/animacoes/explosao_nave.tscn")

var cena_bala = preload("res://cenas/jogador/bala.tscn")
@onready var marca_balas = [$SpriteNave/PontaDireita, $SpriteNave/PontaEsquerda, $SpriteNave/MeioDireita, $SpriteNave/MeioEsquerda, $SpriteNave/CentralDireita, $SpriteNave/CentralEsquerda]

#separa nave do propulsor
@onready var spriteFogo = $SpriteFogo
@onready var spriteNave = $SpriteNave

#guarda animações em variáveis
var spriteFogoNormal = "FogoNormal"
var spriteFogoRapido = "FogoRapido"
var spriteNaveArmada = "NaveArmada"

#nave com animação do fogo para a velocidade normal
var spriteFogoAtual = spriteFogoNormal

#nave inicia não armada
var naveArmada := false

#cria a variável global de movimento nave
var movNave

#função que roda 1 vez quando o jogo inicia
func _ready():
	spriteFogo.play(spriteFogoAtual)

#função que roda a cada frame
func _process(delta):
	if not vivo:
		return
	if Input.is_action_pressed("Acelerar"):
		vel_nave_atual = vel_nave_rapida
		vel_angular_atual = vel_angular_base * 2
		spriteFogoAtual = spriteFogoRapido
	else:
		vel_nave_atual = vel_nave_base
		vel_angular_atual = vel_angular_base
		spriteFogoAtual = spriteFogoNormal
	if Input.is_action_pressed("paraEsquerda"):
		rotation -= vel_angular_atual * delta
	if Input.is_action_pressed("paraDireita"):
		rotation += vel_angular_atual * delta
	if Input.is_action_pressed("paraTras"):
		movNave = Vector2.DOWN.rotated(rotation) * vel_nave_atual
		position += movNave * delta
	if Input.is_action_pressed("paraFrente") or Input.is_action_pressed("Acelerar"):
		movNave = Vector2.UP.rotated(rotation) * vel_nave_atual
		position += movNave * delta
	if Input.is_action_just_pressed("Armar"):
		if not spriteNave.is_playing():
			armar()
	if naveArmada and Input.is_action_just_pressed("Atirar"):
		atirar()
	spriteFogo.play(spriteFogoAtual)

#função que diz como animação deve rodar
func armar():
	if not naveArmada:
		spriteNave.play(spriteNaveArmada)
		await spriteNave.animation_finished
		naveArmada = true
	else:
		spriteNave.play_backwards(spriteNaveArmada)
		naveArmada = false

func atirar():
	for m in marca_balas:
		var bala = cena_bala.instantiate()
		get_tree().current_scene.add_child(bala)
		bala.global_position = m.global_position
		bala.global_rotation = global_rotation

#função que diminui a vida
func receber_dano(dano, causa := "asteroide"):
	if not vivo:
		return
	vida_atual -= dano
	vida_atual = max(vida_atual, 0)
	vida_mudou.emit()
	if vida_atual <= 0:
		vivo = false
		EstadoJogo.causa_telafinal = causa
		morrer()

#função que recarrega a cena quando a nave morre
func morrer():
	var explosao = cena_explosao.instantiate()
	get_tree().current_scene.add_child(explosao)
	explosao.global_position = global_position
	visible = false
	$CollisionShape2D.set_deferred("disabled", true)
	await explosao.tree_exited
	get_tree().change_scene_to_file("res://cenas/telas/tela_final.tscn")

func vencer():
	if not vivo:
		return
	vivo = false
	$CollisionShape2D.set_deferred("disabled", true)
	Audio.parar_timer()
	Audio.tocar_vitoria()
	var tween = create_tween()
	tween.tween_property(self, "modulate:a", 0.0, 2.5)
	await tween.finished
	get_tree().change_scene_to_file("res://cenas/telas/tela_final.tscn")

func balancar():
	var tween = create_tween()
	tween.tween_property(spriteNave, "rotation", 0.3, 0.05)
	tween.tween_property(spriteNave, "rotation", 0.0, 0.05)
	tween.tween_property(spriteNave, "rotation", -0.3, 0.05)
	tween.tween_property(spriteNave, "rotation", 0.0, 0.05)
