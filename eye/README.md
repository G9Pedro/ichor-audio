# Eye

See a piece of music.

Eye reads a song and draws a film of it. Nothing is animated by hand and nothing is chosen for
a particular piece: the pictures come from the chords, the notes, who plays them, how hard, and how long. It is written in
Blood and runs on the graphics card of a Mac. It is one of the four parts of [Ichor](../README.md).

```
ichor film SONG.song OUT.mp4
```

That is the water look, upright, with sound. If `SONG.wav` lies beside the song it is the sound; if not, the orchestra plays
it first.

## Two choices

| `--look` | What the music becomes |
| --- | --- |
| `water` | Notes hang over a dark sea and come down. Where one lands the sea is really disturbed, at the note's own pitch and strength. The sun rises once. |
| `ink` | The score is ruled in pencil and played with a brush. Water carries the paint through the paper and dries. One chord is written in gold. |
| `iris` | Every note is a fibre strung from the pupil of an eye. The pupil opens to the swell of the music, and in a silence the eye shuts. |

`--look all` draws the piece once in each. The sound is played only once.

| `--format` | Size | |
| --- | --- | --- |
| `vertical` | 1080 x 1920 | what matters stays clear of the bottom, the top and the right edge, where apps put their buttons |
| `portrait` | 1080 x 1350 | |
| `square` | 1080 x 1080 | |
| `landscape` | 1920 x 1080 | ink is written from left to right, the sea is wide, the eye fills the frame |
| `all` | | a film of each, `OUT-vertical.mp4` and so on |

Every shape is composed for itself; none is cut out of another. `--size 2160` gives 4K. `--draft yes` is for a quick look.

## More control

Everything else can stay as it is. It goes after the command as `--name value`, or in `SONG.look` beside the song, or in a file
named by `--with`, one `name value` to a line. `ichor eye help` lists all of it.

```
look    ink
peak    52.86     // the second everything else is saved for; the song's own if not given
roam    0.5       // half the camera movement
speed   1.3       // notes travel faster
turn    20        // every colour turned by 20 degrees
```

## Short films

A `.cuts` file says which passages to film. The lines before the first `cut` hold for all of them.

```
ichor eye cuts eye/cuts/second-cup.cuts out/cuts
```

`--only ink` makes one of them. `format` may name several shapes, and gives a film of each. When the music has been recorded
again, the films follow with one command. With `--stems`, a folder with every part by itself, the picture is moved to where each note is really heard:

```
ichor eye cuts eye/cuts/second-cup.cuts out/cuts --sound NEW.wav --stems NEW-STEMS
```

A stem is named after its part, `cellos.cello.long.wav`; the orchestra writes them that way.

## A look of your own

A look is one file: a text in Metal's shading language with a few remarks at the top that say what is in it.

```
// look rain
// scene rain_f
// under drop_v drop_f fine
// exposure 1.2

vertex Drop drop_v(...) { ... }      // places one note
fragment float4 drop_f(...) { ... } // colours it
fragment float4 rain_f(...) { ... }  // the picture, with the notes as a texture
```

Use it with `--look rain.metal`; nothing is rebuilt. To have it ship under its name, put the same text in `src/rain.blood` as a
constant and add that word to `looks()` in `src/look.blood`.

| Line | Meaning |
| --- | --- |
| `look NAME` | must be there |
| `scene F` | the fragment function that makes the picture; must be there |
| `under V F` | notes drawn into a picture the scene can read, up to three. `fine` at full size, `merge` so that the stronger covers and they do not add up |
| `over V F` | notes drawn on top. `ringing` only those that sound, `copies N` for each, `single` once and not for every note |
| `tank SHAPE W H ...`, `states N`, `step K RATE WARM`, `settle K`, `push V F` | something simulated: its cells for each shape, its memory, the function for one step, how many a second, how many seconds it needs to forget where it began, what the notes do to it |
| `carve K W H` | a picture worked out once, before the first frame |
| `exposure`, `grain`, `edge`, `print` | how light becomes a picture; `print` is for paper |

What a function is told about a frame and a note is in `src/stage.blood`, field by field.

## How it works

**Colour is harmony.** A chord gets a brightness from where its notes lie on the circle of fifths, against the key. Bright is
warm and light, dark is cold and deep, which is how listeners match music to colour across cultures [1]. The colours are mixed
in OKLCH, where equal steps look equal. A note that does not belong to the chord has the colour across from it.

**Movement has weight.** The camera, the pupil and the eyelid are masses on springs, pulled by the music. The walk of the camera
is smooth chance, never a wheel, and in a silence it holds still.

**The sea** is the wave equation on a grid of 13 units, 240 steps a second. A note presses it down where it lands and then
shakes it at a wavelength that halves with every octave, so rings cross, cancel and bounce off notes that stand in the water.

**The paper** is shallow water over a rough floor. Water runs until dry paper holds it, dries fastest at its edge and so carries
the paint there, and lifts paint again when it comes back.

**The band** counts as much as the orchestra. Drums hit the sea, dot the paper and raise folds in the eye; a plucked string falls as a drop and
an electric piano rings. It is recorded close, so its picture does not wait for a hall.

**The eye** is carved once, in layers, from noise and nets of cells, then lit by one lamp with shadows between the strands.

**Sound and picture.** The sound of a note is late: it crosses the room to the microphones, and a reed needs time to speak. The
picture waits for both. A note lights up in the first frame whose middle it has reached. `ichor eye check SONG.song --stems DIR`
measures what is left, part by part.

**Safety.** `ichor eye check` counts flashes as WCAG 2.3.1 defines them, for the whole picture and for each twelfth of it. The limit is
three a second. A twelfth flashes when its mean does, or when a quarter of it turns dark and light together, so two halves that trade
places count too. What is finer than about a degree of sight, such as specks and the grain of paper, melts into its surroundings and
does not count, and neither do a few marks that pass one after another. Saturated red is counted by itself, as WCAG asks, with the
same limit. It looks at every frame the film would have with the same settings, so give it those you film with. It also takes a `.cuts`
file. The looks stay under the limit on the pieces they were tried on; check yours.

**The same film twice.** Everything a frame needs is worked out from the time of the piece, and a simulation always starts the
same number of seconds before a clip. The same command gives the same pictures, to the last bit.

## Limits

- It needs macOS and a graphics card that speaks Metal.
- There is no window. `ichor eye frame` and `ichor eye sheet` make stills, `--draft yes` a quick film.
- Pieces without recorded parts are placed by a table of how long instruments take to speak, measured on two pieces.
- On the Mac it was made on, at full size and 60 frames a second, ink runs at 0.7 to 1 times real time; the others are faster.

## Sources

1. Palmer, Schloss, Xu, Prado-León: Music-color associations are mediated by emotion. PNAS 2013.
   https://pmc.ncbi.nlm.nih.gov/articles/PMC3670360
2. ITU-R BT.1359: Relative timing of sound and vision for broadcasting.
   https://www.itu.int/dms_pubrec/itu-r/rec/bt/R-REC-BT.1359-1-199811-I!!PDF-E.pdf
3. Curtis, Anderson, Seims, Fleischer, Salesin: Computer-generated watercolor. SIGGRAPH 1997. The idea of water, wet paint and dry
   paint as three layers.
4. The films of Oskar Fischinger and Mary Ellen Bute, and Stephen Malinowski's Music Animation Machine, which came long before.

No fonts, pictures or sounds of others are used.
