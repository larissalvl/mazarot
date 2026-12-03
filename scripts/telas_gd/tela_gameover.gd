extends Control

@onready var mensagem = $Mensagem

var mensagens := {
	"sol": "Superaquecimento crítico. O casco não resistiu ao calor: você chegou perto demais da estrela por tempo demais.",
	"asteroide": "Impacto fatal. A chuva de asteroides rompeu o casco e os sistemas falharam.",
	"tempo": "O tempo acabou antes de a saída se revelar, e a humanidade ficou sem rota de fuga."
}

func _ready() -> void:
	Audio.parar_timer()
	mensagem.text = mensagens.get(EstadoJogo.causa_morte, "A missão fracassou.")

func _on_botao_jogar_novamente_pressed() -> void:
	Audio.tocar_clique()
	get_tree().change_scene_to_file("res://cenas/telas/tela_jogo.tscn")


func _on_botao_sair_pressed() -> void:
	get_tree().quit()
