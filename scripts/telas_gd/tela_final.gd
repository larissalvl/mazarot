extends Control

@onready var titulo = $Titulo
@onready var mensagem = $Mensagem

var mensagens := {
	"sol": "Superaquecimento crítico. O casco não resistiu ao calor: você chegou perto demais da estrela por tempo demais.",
	"asteroide": "Impacto fatal. A chuva de asteroides rompeu o casco e os sistemas falharam.",
	"tempo": "O tempo acabou antes de a saída se revelar, e a humanidade ficou sem rota de fuga.",
	"vitoria": "A passagem se abriu. Você atravessou o buraco de minhoca e deixou o Sistema Solar em colapso para trás. A IA de bordo registra: a espécie humana tem um novo começo."
}

func _ready() -> void:
	Audio.parar_timer()
	mensagem.text = mensagens.get(EstadoJogo.causa_telafinal, "A missão fracassou.")
	if EstadoJogo.causa_telafinal == "vitoria":
		$Titulo.text = "Vitória!"

func _on_botao_jogar_novamente_pressed() -> void:
	Audio.tocar_clique()
	get_tree().change_scene_to_file("res://cenas/telas/tela_jogo.tscn")


func _on_botao_sair_pressed() -> void:
	get_tree().quit()
