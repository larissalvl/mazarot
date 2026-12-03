extends CanvasLayer

@export var tempo_total := 1200.0
@export var tempo_alerta := 60.0
@export var tempo_pisca := 5.0
var tempo_restante := 0.0
var alarme_tocando := false
var esgotado := false
@onready var nave = get_tree().get_first_node_in_group("nave")

@onready var label_tempo = $labelTempo

func _ready():
	tempo_restante = tempo_total
	atualizar_texto()

func _process(delta):
	tempo_restante = max(tempo_restante - delta, 0.0)
	if tempo_restante <= 0.0 and not esgotado:
		esgotado = true
		nave.receber_dano(nave.vida_maxima, "tempo")
	atualizar_texto()

func atualizar_texto():
	var total := ceili(tempo_restante)
	var minutos := floori(total / 60.0)
	var segundos := total % 60
	label_tempo.text = "%02d:%02d" % [minutos, segundos]
	if tempo_restante <= tempo_alerta:
		label_tempo.add_theme_color_override("font_color", Color.RED)
	if tempo_restante > 0.0 and tempo_restante <= tempo_pisca:
		label_tempo.visible = fmod(tempo_restante, 1.0) > 0.5
		if not alarme_tocando:
			alarme_tocando = true
			Audio.tocar_timer()
	else:
		label_tempo.visible = true
