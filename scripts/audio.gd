extends Node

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
