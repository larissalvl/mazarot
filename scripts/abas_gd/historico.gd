extends CanvasLayer

@onready var btn_historico := %BtnHistorico
@onready var painel := %Painel
@onready var btn_fechar := %BtnFechar
@onready var lista := %Lista

var fonte := preload("res://fontes/Geist_Pixel/GeistPixel-Regular-VariableFont_ELSH.ttf")

func atualizar_lista():
	for l in lista.get_children():
		l.queue_free()
	for h in EstadoJogo.historico:
		var cartao = PanelContainer.new()
		var cartao_estilo = StyleBoxFlat.new()
		cartao_estilo.bg_color = Color(0.137, 0.196, 0.267, 0.722)
		cartao_estilo.set_content_margin_all(12)
		cartao.add_theme_stylebox_override("panel", cartao_estilo)
		
		var bloco_msg = VBoxContainer.new()
		var titulo = Label.new()
		titulo.text = h["titulo"]
		titulo.add_theme_font_override("font", fonte)
		titulo.add_theme_color_override("font_color", Color(0.0, 159.0, 193.0, 255.0))
		var msg = Label.new()
		msg.text = h["texto"]
		msg.add_theme_font_override("font", fonte)
		msg.add_theme_font_size_override("font_size", 15)
		msg.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		msg.custom_minimum_size.x = 545
		msg.horizontal_alignment = HORIZONTAL_ALIGNMENT_FILL
		
		bloco_msg.add_child(titulo)
		bloco_msg.add_child(msg)
		cartao.add_child(bloco_msg)
		lista.add_child(cartao)
		lista.move_child(cartao, 0)


func _on_btn_historico_pressed() -> void:
	atualizar_lista()
	painel.visible = true


func _on_btn_fechar_pressed() -> void:
	Audio.tocar_clique()
	painel.visible = false
