🇧🇷 [Leia em português](README.md)

# Mazarot

A 2D spaceship game built with Godot 4.7. The Solar System is collapsing: celestial bodies are vanishing and asteroid showers are more frequent than ever. Your mission is to follow the signals left on each planet, decode the message and find the way out before the clock runs out.

[add screenshots/GIF here]

## How to play

### Goal
You start near Earth, guided by the ship's onboard AI. Each planet you visit reveals a fun fact and a clue pointing to your next destination. Once every clue has been decoded, head to Neptune: that is where the passage opens. Fly through the wormhole to win.

### How you lose
- **The Sun:** the closer you get, the hotter it gets and the more damage you take.
- **Asteroids:** every hit drains your health. You can shoot them down.
- **Time:** you have 10 minutes before the collapse.

### Controls

| Action | Keys |
|---|---|
| Move forward | W / ↑ |
| Move backward | S / ↓ |
| Rotate left | A / ← |
| Rotate right | D / → |
| Boost | Z |
| Arm / disarm the ship | Q |
| Shoot (while armed) | X |
| Back to the title screen | Esc |
| Open the message log | on-screen button (mouse) |

## Download and play on Windows

1. Go to this repository's **[Releases](../../releases)** tab and download **`Mazarot.exe`** from version **v1.0** (about 117 MB).
2. Double-click the file. No installation needed.

### About Windows warnings
The game is **not digitally signed**: code signing costs money, and this is a study project. Because of that, Windows may show a warning the first time you run it.

- **"Windows protected your PC" (SmartScreen):** click **"More info"**, then **"Run anyway"**.
- **Smart App Control (Windows 11):** this feature may block the `.exe` without offering a way to run it anyway. If that happens, the alternative is to run the game from the source code (next section). **I don't recommend turning the feature off:** on Windows 11, once it is disabled, it can only be turned back on by reinstalling Windows.

The source code is open in this repository for anyone who wants to check it: the game doesn't access the internet, doesn't read or write files on your computer, and does nothing beyond running locally.

## Running from source

1. Install [Godot 4.7](https://godotengine.org/download).
2. Clone the repository:
   ```
   git clone <this repository's URL>
   ```
3. Download the **Drumnik** font for free from [Fontfabric](https://www.fontfabric.com/) and place `Drumnik-Clean.woff2` in `fontes/Drumnik/Commercial/Web/WOFF2/`. Its license doesn't allow redistributing the font file, so it isn't included in the repository.
4. Open Godot, import the `project.godot` file and press **F5**.

## Features

- **Minimap** drawn in code, where each planet only shows up after you visit it.
- **Per-planet clues:** pop-ups from the onboard AI that pause the game and move the story forward.
- **Message log** to reread every clue you have received.
- **Sun heat zone:** a screen tint and damage that both increase as you get closer.
- **Asteroid showers** heading toward the Sun, which you can destroy with the ship's 6 cannons.
- **Collapse clock:** turns red in the last minute and sounds an alarm in the final 5 seconds.
- **Wormhole** hidden until every clue is decoded, with a purple tint that intensifies as you approach.
- **End screen** with 4 different messages: Sun, asteroid, time's up or victory.

## What I learned and applied in Godot

- **Instanced scenes and `@export`:** all 8 planets share one scene, configured through the Inspector (texture, title, message).
- **Signals:** connected in the editor (`body_entered`, `pressed`, `timeout`) and in code, plus a custom signal (`vida_mudou`) to update the HUD.
- **2D physics:** `CharacterBody2D` for the ship and `Area2D` for planets, zones and asteroids, using `set_deferred` to change collisions safely during physics callbacks.
- **Groups** (`nave`, `planetas`, `sol`, `buraco`, `balas`) to find nodes without hard-coded paths.
- **Autoloads:** `EstadoJogo`, which keeps state across scenes, and `Audio`, which keeps sounds playing through scene changes.
- **Pausing the scene tree** (`get_tree().paused`) combined with `process_mode`, so pop-ups keep working while the game is paused.
- **`await` with signals** to wait for an animation, an explosion or a pop-up to close.
- **Tweens** for the victory fade-out and the ship's shake when it takes damage.
- **CanvasLayer** for the HUD, pop-ups and screen tints.
- **Custom drawing** with `_draw()` for the minimap, and **Parallax2D** for a procedurally generated starfield.

## Credits and licenses

### Audio

| Used for | File / title | Author | License | Link |
|---|---|---|---|---|
| Background music | Background space track ("My Very Own Dead Ship") | yd | CC0 | [OpenGameArt](https://opengameart.org/content/background-space-track) |
| Victory sound | Reversing Time / Stuck in Time | isaiah658 | CC0 | [OpenGameArt](https://opengameart.org/content/reversing-time-stuck-in-time) |
| Clock | Ticking clock. | bart | CC0 | [OpenGameArt](https://opengameart.org/content/ticking-clock) |
| Ship explosion | Chunky Explosion | Joth | CC0 | [OpenGameArt](https://opengameart.org/content/chunky-explosion) |
| Asteroid explosion | Explosion somewhere far | pauliuw | CC0 | [OpenGameArt](https://opengameart.org/content/explosion-somewhere-far) |
| Asteroid impact | flash bang sound | teeeece | CC0 | [OpenGameArt](https://opengameart.org/content/flash-bang-sound) |
| Shooting | Space Shoot Sounds (alienshoot1) | Robin Lamb | CC0 | [OpenGameArt](https://opengameart.org/content/space-shoot-sounds) |
| Button click | Click sounds(6) | pauliuw | CC0 | [OpenGameArt](https://opengameart.org/content/click-sounds6) |

### Fonts

| Font | Author | License | Link |
|---|---|---|---|
| Drumnik (not included in the repository) | Fontfabric | Fontfabric Free Font EULA | [Fontfabric](https://www.fontfabric.com/) |
| Geist Pixel | Vercel | SIL Open Font License 1.1 (`fontes/Geist_Pixel/OFL.txt`) | [GitHub](https://github.com/vercel/geist-font) |

### Images

All sprites (ship, planets, asteroids, explosions, shots, stars), buttons and the logo are original work.
