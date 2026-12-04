extends CanvasLayer

@onready var barra_vida = $barraVida
@onready var nave = get_tree().get_first_node_in_group("nave")
#cópia do estilo, para mudar a cor só desta barra (e não do recurso compartilhado)
@onready var fill = barra_vida.get_theme_stylebox("fill").duplicate()

func _ready():
	barra_vida.add_theme_stylebox_override("fill", fill)
	atualizar_vida()
	nave.vida_mudou.connect(atualizar_vida)

func atualizar_vida():
	barra_vida.max_value = nave.vida_maxima
	barra_vida.value = nave.vida_atual
	if barra_vida.value <= 0.25 * barra_vida.max_value:
		fill.bg_color = Color("#ff0000ff")
	elif barra_vida.value <= 0.55 * barra_vida.max_value:
		fill.bg_color = Color("#fdea00")
	else:
		fill.bg_color = Color("#75e9fb")
