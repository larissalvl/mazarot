extends Control


func _on_botao_jogar_pressed():
	Audio.tocar_clique()
	get_tree().change_scene_to_file("res://cenas/telas/tela_jogo.tscn")

func _on_botao_sair_pressed():
	Audio.tocar_clique()
	#espera um pouquinho para o clique ser ouvido antes de fechar
	await get_tree().create_timer(0.2).timeout
	get_tree().quit()
