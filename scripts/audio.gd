extends Node

func _ready():
	#o Audio roda mesmo pausado, mas o tique-taque deve parar junto com o jogo (ex.: pop-up aberto)
	$SfxTimer.process_mode = Node.PROCESS_MODE_PAUSABLE

func tocar_clique():
	$SfxClique.play()

func tocar_batida():
	$SfxBatida.play()

func tocar_explosao_nave():
	$SfxExplosaoNave.play()

func tocar_explosao_asteroide():
	$SfxExplosaoAsteroide.play()

func tocar_tiro():
	$SfxTiro.play()

func tocar_timer():
	$SfxTimer.play()

func parar_timer():
	$SfxTimer.stop()

func tocar_vitoria():
	$SfxVitoria.play()

func parar_vitoria():
	$SfxVitoria.stop()
