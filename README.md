🇺🇸 [Read in English](README.en.md)

# Mazarot

Jogo 2D de nave espacial feito na Godot 4.7. O Sistema Solar está entrando em colapso: astros desaparecem e chuvas de asteroides ficam cada vez mais frequentes. Sua missão é seguir os sinais deixados nos planetas, decifrar a mensagem e encontrar a saída antes que o relógio zere.

[adicionar prints/GIF aqui]

## Como jogar

### Objetivo
Você começa perto da Terra, guiada pela IA de bordo. Cada planeta visitado revela uma curiosidade e uma pista que aponta o próximo destino. Depois de decifrar todas as pistas, siga até Netuno: lá a passagem se abre. Atravesse o buraco de minhoca para vencer.

### Derrota
- **Sol:** quanto mais perto do Sol, mais calor e mais dano.
- **Asteroides:** cada batida tira vida. Dá para destruí-los a tiros.
- **Tempo:** você tem 10 minutos antes do colapso.

### Controles

| Ação | Teclas |
|---|---|
| Ir para frente | W / ↑ |
| Ir para trás | S / ↓ |
| Girar para a esquerda | A / ← |
| Girar para a direita | D / → |
| Acelerar | Z |
| Armar / desarmar a nave | Q |
| Atirar (com a nave armada) | X |
| Voltar para a tela inicial | Esc |
| Abrir o histórico de mensagens | botão no canto da tela (mouse) |

## Como baixar e jogar no Windows

1. Acesse a aba **[Releases](../../releases)** deste repositório e baixe o arquivo **`Mazarot.exe`** da versão **v1.0** (cerca de 117 MB).
2. Dê dois cliques no arquivo. Não precisa instalar nada.

### Aviso sobre alertas do Windows
O jogo **não tem assinatura digital**: ela é paga, e este é um projeto de estudo. Por isso o Windows pode mostrar um alerta na primeira vez que você abrir o jogo.

- **"O Windows protegeu seu computador" (SmartScreen):** clique em **"Mais informações"** e depois em **"Executar assim mesmo"**.
- **"Controle inteligente de aplicativos" (Windows 11):** esse recurso pode bloquear o `.exe` sem oferecer a opção de executar mesmo assim. Nesse caso, a alternativa é rodar o jogo pelo código-fonte (próxima seção). **Não recomendo desligar o recurso:** no Windows 11, depois de desligado, ele só volta a ser ligado reinstalando o sistema.

O código-fonte está aberto neste repositório para quem quiser conferir: o jogo não acessa a internet, não lê nem grava arquivos no computador e não faz nada além de rodar localmente.

## Como rodar pelo código-fonte

1. Instale a [Godot 4.7](https://godotengine.org/download).
2. Clone o repositório:
   ```
   git clone <URL deste repositório>
   ```
3. Baixe a fonte **Drumnik** gratuitamente no site da [Fontfabric](https://www.fontfabric.com/) e coloque o arquivo `Drumnik-Clean.woff2` em `fontes/Drumnik/Commercial/Web/WOFF2/`. A licença dela não permite redistribuir o arquivo, por isso ele não está no repositório.
4. Abra o Godot, importe o arquivo `project.godot` e aperte **F5**.

## Funcionalidades

- **Minimapa** desenhado por código, em que cada planeta só aparece depois de visitado.
- **Pistas por planeta:** pop-ups da IA de bordo que pausam o jogo e encadeiam a história.
- **Histórico de mensagens** para reler todas as pistas recebidas.
- **Zona de calor do Sol:** um filtro de tela e um dano que aumentam conforme a distância.
- **Chuva de asteroides** em direção ao Sol, que podem ser destruídos com os 6 canhões da nave.
- **Relógio de colapso:** fica vermelho no último minuto e toca um alarme nos 5 segundos finais.
- **Buraco de minhoca** escondido até todas as pistas serem decifradas, com um filtro roxo que se intensifica na aproximação.
- **Tela final** com 4 mensagens diferentes: Sol, asteroide, tempo esgotado ou vitória.

## O que aprendi e apliquei na Godot

- **Cenas instanciadas e `@export`:** os 8 planetas usam a mesma cena, configurada pelo Inspetor (textura, título, mensagem).
- **Sinais:** conectados pelo editor (`body_entered`, `pressed`, `timeout`) e por código, além de um sinal próprio (`vida_mudou`) para atualizar o HUD.
- **Física 2D:** `CharacterBody2D` para a nave e `Area2D` para planetas, zonas e asteroides, com `set_deferred` para alterar colisões com segurança durante callbacks de física.
- **Grupos** (`nave`, `planetas`, `sol`, `buraco`, `balas`) para encontrar nós sem depender de caminhos fixos.
- **Autoloads:** `EstadoJogo`, que guarda o estado entre cenas, e `Audio`, que mantém os sons tocando na troca de cenas.
- **Pausa da árvore** (`get_tree().paused`) combinada com `process_mode`, para os pop-ups funcionarem com o jogo parado.
- **`await` com sinais**, para esperar uma animação, uma explosão ou o fechamento de um pop-up.
- **Tweens** para o fade da vitória e o balanço da nave ao levar dano.
- **CanvasLayer** para HUD, pop-ups e filtros de tela.
- **Desenho personalizado** com `_draw()` no minimapa e **Parallax2D** para o fundo estrelado gerado por código.

## Créditos e licenças

### Áudio

| Uso | Arquivo / título | Autor | Licença | Link |
|---|---|---|---|---|
| Música de fundo | Background space track ("My Very Own Dead Ship") | yd | CC0 | [OpenGameArt](https://opengameart.org/content/background-space-track) |
| Som da vitória | Reversing Time / Stuck in Time | isaiah658 | CC0 | [OpenGameArt](https://opengameart.org/content/reversing-time-stuck-in-time) |
| Relógio | Ticking clock. | bart | CC0 | [OpenGameArt](https://opengameart.org/content/ticking-clock) |
| Explosão da nave | Chunky Explosion | Joth | CC0 | [OpenGameArt](https://opengameart.org/content/chunky-explosion) |
| Explosão dos asteroides | Explosion somewhere far | pauliuw | CC0 | [OpenGameArt](https://opengameart.org/content/explosion-somewhere-far) |
| Batida em asteroide | flash bang sound | teeeece | CC0 | [OpenGameArt](https://opengameart.org/content/flash-bang-sound) |
| Tiro | Space Shoot Sounds (alienshoot1) | Robin Lamb | CC0 | [OpenGameArt](https://opengameart.org/content/space-shoot-sounds) |
| Clique dos botões | Click sounds(6) | pauliuw | CC0 | [OpenGameArt](https://opengameart.org/content/click-sounds6) |

### Fontes

| Fonte | Autor | Licença | Link |
|---|---|---|---|
| Drumnik (não incluída no repositório) | Fontfabric | Fontfabric Free Font EULA | [Fontfabric](https://www.fontfabric.com/) |
| Geist Pixel | Vercel | SIL Open Font License 1.1 (`fontes/Geist_Pixel/OFL.txt`) | [GitHub](https://github.com/vercel/geist-font) |

### Imagens

Todos os sprites (nave, planetas, asteroides, explosões, tiros, estrelas), botões e o logo são de autoria própria.
