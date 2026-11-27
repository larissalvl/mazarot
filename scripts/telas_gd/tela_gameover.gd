extends Control


func _on_botao_jogar_novamente_pressed() -> void:
	Audio.tocar_clique()
	get_tree().change_scene_to_file("res://cenas/telas/tela_jogo.tscn")


func _on_botao_sair_pressed() -> void:
	get_tree().quit()
