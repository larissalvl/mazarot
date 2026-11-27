extends Node

var ja_viu_intro := false

var historico = []

func registrar_msg(titulo: String, texto: String):
	historico.append({"titulo": titulo, "texto": texto})
