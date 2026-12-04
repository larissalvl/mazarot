extends Node2D

var molde_cena_popup := preload("res://cenas/abas/pop_up.tscn")
var molde_asteroide := preload("res://cenas/galaxia/asteroids.tscn")

func _ready() -> void:
	var titulo := "//MISSÃO DE URGÊNCIA"
	var msg := "Sistemas reativados. Aqui é a IA de bordo: acompanharei sua viagem e traduzirei os sinais que encontrarmos.

O Sistema Solar está entrando em colapso. Astros estão desaparecendo e as chuvas de asteroides são mais frequentes que nunca. A você foi designada a missão de salvar a espécie humana encontrando a saída mais rápida.

Meus registros indicam que essa saída existe, mas ela só se revela a quem seguir as pistas espalhadas pelo espaço, na ordem certa. O primeiro sinal repousa no mundo de ferrugem, onde duas luas pequenas e disformes giram sobre areia vermelha."
	#a intro sempre fica no histórico, mesmo quando o pop-up não aparece de novo
	EstadoJogo.registrar_msg(titulo, msg)
	if EstadoJogo.ja_viu_intro == false:
		var popup := molde_cena_popup.instantiate()
		add_child(popup)
		popup.estabelecer_titulo(titulo)
		popup.estabelecer_msg(msg)
		popup.estabelecer_texto_botao("Iniciar missão")
		EstadoJogo.ja_viu_intro = true

func criar_asteroide():
	var nave = get_tree().get_first_node_in_group("nave")
	var buraco = get_tree().get_first_node_in_group("buraco")
	if buraco != null and nave.global_position.distance_to(buraco.global_position) < 3000.0:
		return
	var asteroide = molde_asteroide.instantiate()
	var angulo = randf_range(0.0, TAU)
	var direcao = Vector2.from_angle(angulo)
	var raio = 700.0
	asteroide.position = nave.position + direcao * raio
	add_child(asteroide)

func _on_timer_timeout() -> void:
	criar_asteroide()
