extends Area2D

@export var icone_planeta_minimapa: Texture2D
@export var planeta_jogo: Texture2D
var descoberto := false

var molde_cena_popup := preload("res://cenas/abas/pop_up.tscn")

#Configurações das dicas:
var ja_viu_dica := false
@export var ocultar_popup: bool
#marca o planeta que anuncia a passagem e abre o buraco (Netuno)
@export var abre_passagem: bool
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
	#o planeta entra no minimapa assim que a nave passa por ele
	descoberto = true
	if ja_viu_dica:
		return
	#o planeta da passagem (Netuno) só mostra o pop-up depois de todas as dicas
	if abre_passagem and not todas_dicas_vistas():
		return
	var popup := molde_cena_popup.instantiate()
	add_child(popup)
	popup.estabelecer_titulo(titulo)
	popup.estabelecer_msg(mensagem)
	popup.estabelecer_texto_botao(btn)
	ja_viu_dica = true
	EstadoJogo.registrar_msg(titulo, mensagem)
	if abre_passagem:
		#espera o jogador fechar o pop-up para o buraco surgir na frente dele
		await popup.tree_exited
		if not is_inside_tree():
			return
		var buraco = get_tree().get_first_node_in_group("buraco")
		if buraco != null:
			buraco.aparecer()

#confere se todas as dicas (planetas sem ocultar_popup e sem abre_passagem) já foram vistas
func todas_dicas_vistas() -> bool:
	for p in get_tree().get_nodes_in_group("planetas"):
		if not p.ocultar_popup and not p.abre_passagem and not p.ja_viu_dica:
			return false
	return true
