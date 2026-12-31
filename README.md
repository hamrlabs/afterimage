# Afterimage

On Apple Silicon macOS, run `./play` here. The first run needs Git, Xcode
command line tools and internet access for Bloodshot and its pinned Blood
compiler. Subsequent runs can launch `bin/afterimage` directly.

Run `./bundle` to build `bin/Afterimage.app` for Finder and the Dock.
It renders `game/icon.blood` through Bloodshot at 1024×1024, creates the
macOS icon sizes, and signs the app locally. Launch with `open bin/Afterimage.app`.

Press Space to start, pause, resume or retry. Move with WASD or the arrows.
Escape closes the window. Switching away pauses a live game.

Each five seconds adds a pink ghost that repeats those five seconds forever.
Pink rings mark the start of a new recording's replay. Ghosts are harmless
for the first 0.4 seconds of each loop. Dodge their bodies; trails are safe.
Collect gold within 2.5 seconds of the previous pickup to chain up to 5×.
Survival earns 10 points per second. The best score lasts until you quit.

M toggles music and F toggles effects. Blood's `audio` and `audio.sfx`
generate the stereo sounds at startup. `game/music.blood` sequences
*Phase Shift*, a 144 BPM, 20-second techno loop. `game/sound.blood` makes
the cues and `game/playback.m` plays the generated buffers via AVFoundation.
Run `bin/afterimage --render-audio` to export both WAV previews in the
current directory.

## Development

Edit `game/`. `play` stages local copies of Bloodshot's `src/` and `pkg/`
at the paths its workspace manifests require. `game/main.blood` runs the
native Blood UI window and fixed 60 Hz simulation, `game/game.blood` holds
the rules and recordings, and `game/art.blood` uses Bloodshot Sketch for
the arena, animated trails, bursts and actors.

```sh
./play check afterimage.main
./play lint main.blood game.blood art.blood music.blood sound.blood icon.blood
./play test -k 'techno loop'
./play test -k 'arcade sounds'
./play test -k 'ghost warns'
./play test -k 'independent recordings'
AFTERIMAGE_SMOKE=1 ./play
```

The smoke test posts synthetic key events to the window and captures
`bin/title.png` and `bin/play.png` before exiting.
