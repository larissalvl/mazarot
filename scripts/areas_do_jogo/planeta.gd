extends Area2D

@export var icone_planeta_minimapa: Texture2D
@export var planeta_jogo: Texture2D
var descoberto := false

@onready var nave = get_tree().get_first_node_in_group("nave")
var molde_cena_popup := preload("res://cenas/abas/pop_up.tscn")

#Configurações das dicas:
var ja_viu_dica := false
@export var ocultar_popup: bool
@export var titulo: String
@export var mensagem: String
@export var btn: String

func _ready():
	$Planeta.texture = planeta_jogo
	if ocultar_popup:
		descoberto = true

func _on_body_entered(_body: Node2D) -> void:
	if ocultar_popup:
		return
	else:
		if not ja_viu_dica:
			descoberto = true
			var popup := molde_cena_popup.instantiate()
			add_child(popup)
			popup.estabelecer_titulo(titulo)
			popup.estabelecer_msg(mensagem)
			popup.estabelecer_texto_botao(btn)
			ja_viu_dica = true
			EstadoJogo.registrar_msg(titulo, mensagem)
