# NES DEV IDE 🎮

**Make real NES games in BASIC, inside a single HTML file. Free. No install. No excuses.**

![The IDE running the Firefly demo game](screenshot-ide.png)

Write BASIC (with English *or* Turkish keywords), press **▶ RUN**, and your code becomes genuine 6502 machine code in a `.nes` ROM, running in the built-in emulator. On your desktop. On your phone. On the bus, while pretending to answer emails.

## What’s in the box

- **A BASIC compiler for the NES**: sprites, tiles, palettes, sound, arrays, strings, functions, even classes.
- **Editors for everything**: code (with autocomplete), sprites, levels, music, menus and GUI screens.
- **A real debugger**: tap a line number to set a breakpoint, watch variables change, step line by line.
- **Built-in emulator** with on-screen buttons and keyboard support for two players.
- **One-click TR ⇄ EN** translation of your code.
- **26 example programs**, plus **Firefly**, a small night-time arcade game ([`firefly.bas`](firefly.bas), ready ROM: [`firefly.nes`](firefly.nes)).
- **Export** your ROM (`.nes`) or your whole project (`.nesproj`).

## Quick start

1. Download `index.html` and open it in any modern browser.
2. Paste this, then press **▶ RUN**:

```basic
BG 1
PATTERN 64, "..1111..", ".111111.", "11311311", "11111111", "11111111", "1.1111.1", ".1....1.", "..1111.."
x = 120
y = 112
LOOP
  IF BUTTON(LEFT) THEN
    x = x - 2
  ENDIF
  IF BUTTON(RIGHT) THEN
    x = x + 2
  ENDIF
  IF BUTTON(UP) THEN
    y = y - 2
  ENDIF
  IF BUTTON(DOWN) THEN
    y = y + 2
  ENDIF
  SPRITE 0, x, y, 64, 0
  WAIT_FRAME
ENDLOOP
```

3. Congratulations, you are now a NES developer. Your parents will have questions.

| NES button | Keyboard (player 1) | Keyboard (player 2) |
|---|---|---|
| D-pad | Arrow keys | W A S D |
| A / B | X / Z | F / G |
| Select / Start | Shift / Enter | Q / E |

**F5** or **Ctrl+Enter** runs, **F9** opens the debugger.

## Debugging, the civilised way

![Debugger stopped on a breakpoint, changed values highlighted](screenshot-debugger.png)

Tap a line number. Run. The program stops *before* that line, shows every variable, and highlights what changed since the last stop. It is a lot more pleasant than staring at a black screen and whispering “why”.

## Documentation

👉 **[DOCUMENTATION.md](DOCUMENTATION.md)**: tutorial, language guide, tools, limits and the full command reference, in **English and Turkish**.

## Put it online with GitHub Pages

Repository **Settings → Pages → Deploy from a branch → `main` / root**. Since the IDE is `index.html`, your repository becomes a NES studio with a URL.

## A word about the robot in the room 🤖

Yes, this project was built with help from AI. Also from a human who knew what they wanted, tested it on a real phone, reported bug after bug, and kept saying “it still doesn’t work” until it did.

If you believe code only counts when every byte was typed by hand while suffering, that is a perfectly respectable philosophy. Please enjoy writing your PPU update routine in hex. We’ll be over here, making games. The 6502, for its part, has no opinion on who wrote the compiler. It only checks whether the bytes are right.

*(Fun fact: the compiler was once caught declaring “Game Over” before the first block had even landed. It has since apologised.)*

## Price

**Free.** Not “free trial”, not “free with ads”, not “free until we pivot”. There is no premium tier, no coins, and no *Unlock the Semicolon* DLC. Go make a game.

## License

[MIT](LICENSE). The embedded jsnes emulator stays under its own Apache License 2.0 ([`LICENSE-jsnes.txt`](LICENSE-jsnes.txt)).

## Honest fine print

- ROMs are tested in the built-in emulator. If you run one on real hardware, please open an issue and tell us how it went (photos earn bonus points).
- Math runs **left to right**: `2 + 3 * 4` is `20`. Use parentheses. Your maths teacher is not invited.
- Numbers are 8-bit unless declared `WORD` (16-bit).
## Do you want a try? 
Try to here : https://seyyidkadir.github.io/Nes-Ide-Dev/

**itch.io:** https://seyyidkadir.itch.io/nes-dev-ide


## Credits

- Emulator core: [jsnes](https://github.com/bfirsh/jsnes) by Ben Firshman and contributors, Apache License 2.0 ([`LICENSE-jsnes.txt`](LICENSE-jsnes.txt)).
- Header font: *Press Start 2P*, loaded from Google Fonts.
- NES is a trademark of Nintendo. This project is not affiliated with or endorsed by Nintendo.
