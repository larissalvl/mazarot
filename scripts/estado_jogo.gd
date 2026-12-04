extends Node

var ja_viu_intro := false

var historico = []

var causa_telafinal := ""

func registrar_msg(titulo: String, texto: String):
	#não registra a mesma mensagem duas vezes (ex.: ao jogar novamente)
	for m in historico:
		if m["titulo"] == titulo:
			return
	historico.append({"titulo": titulo, "texto": texto})
