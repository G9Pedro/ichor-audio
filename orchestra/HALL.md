# The hall, and how near and warm each part sounds

The place a piece is played in is a building: walls, balconies, steps, people and microphones, with what each is made of. Sound is followed through it from every chair to every microphone. No recorded echo is used anywhere. Most songs need one line, `hall HALL`, and nothing else on this page.

## For a beginner

In the song, choose a place:

```
hall HALL
```

`SMALL` is a studio, `ROOM` a room for chamber music, `HALL` a great concert hall, `CATHEDRAL` a stone church. `BOX-SMALL`, `BOX-ROOM`, `BOX-HALL` and `BOX-CATHEDRAL` are the plain boxes this library began with.

If it is nearly right, say what you would like different, on the same line:

```
hall HALL ring 1.7 audience half
```

If one part is too sharp or too far away, say so in the `.desk` file beside the song:

```
tone vsolo warm
tone strings bright
```

To try something once without changing a file, give the same words to `play`:

```
ichor play my.song out.wav --hall "ROOM ring 1.3" --tone "vsolo warm"
```

What a flag says wins over the desk, and the desk wins over the song.

## Words after a hall's name

| word | what it does |
|---|---|
| `size 0.6 to 1.6` | every wall of the house so many times as far away; it then rings longer too, unless `ring` says otherwise |
| `ring SECONDS` | how long a chord hangs in the air, by harder or softer walls; the bass stays as warm as it was, as nearly as walls can |
| `warmth 0.8 to 1.5` | how much longer the bass rings than the middle |
| `audience full, half, empty` | empty chairs ring longer |
| `distance near, usual, far, or METRES` | the main microphones nearer to the players or further away |
| `seat NUMBER` | hear it from a seat, with two ears, for headphones |
| `hear all, direct, reflections, tail` | one part of the sound, to study it |
| `temperature`, `humidity` | of the air; dry air takes the top out of the tail |

A hall can only do what its walls can. `hall HALL ring 9` is refused, with the range that is possible and what would move it. A name nobody knows is refused with the names there are. Nothing is ever replaced by something else in silence.

## Tone

`tone WHO` and then `warm`, `usual`, `bright`, or a number from -6 to 6. `WHO` is a part, an instrument, or `strings`, `winds`, `brass`, `drums`, `all`. The last line about a part counts. Without such a line nothing is touched.

It is not a filter. It moves things a player or an engineer would move, and each can be set by itself:

| line | cause |
|---|---|
| `tone vsolo face 40` | the instrument points 40 degrees further away from the main microphones; -40 towards them |
| `tone vsolo back 0.8` | the chair stands 0.8 metres further from the conductor; -0.8 nearer |
| `tone vsolo microphone 0.9` | the close microphone hangs 0.9 metres from the instrument |
| `tone vsolo presence 4` | the close microphone is a brighter one, by 4 decibels around 5000 Hz |
| `tone vsolo bow 1.2` | the bow plays 1.2 times as far from the bridge as usual, and presses less |
| `mix vsolo 0 -4` | the last number is how loud the close microphone is |

`warm` turns the instrument away and moves the bow from the bridge. `bright` turns it towards the microphones, brings the close microphone nearer, louder and brighter, and moves the bow to the bridge. A horn already looks at the wall behind it, so `warm` does little to it. The air belongs to the whole hall: `temperature` and `humidity`.

A plain equaliser is there too, under its own name: `equaliser vsolo 3000 -2`.

`ichor tone my.song --tone "vsolo warm"` plays some of the part both ways and says what changed, octave by octave.

## Players who hear each other

This is on in every song, with nothing written:

```
together 1        every desk hears the others through the hall and tunes, times and balances a little to them, as people do
ringing 1         strings and drums that nobody holds ring along with the others
```

`together 0` and `ringing 0` in the desk, or `--together 0 --ringing 0` for once, turn them off. Numbers between are possible, and a little more than 1 too: up to 1.5 for `together` and 4 for `ringing`.

A piano, a harp and a mallet instrument keep their pitch, whatever the others do; so do drums. The others move towards them by a few cents. Everybody's beat moves by a few thousandths of a second. The two hands of a pianist keep one beat, even when they are written as two parts.

`ichor orchestra listen SCORE.notes` says what the listening did to intervals and to starting together.

## Players who move

Off, unless asked for:

```
moving 1          players turn and lift their instruments a little as they play, as people do; 2 is twice as much
```

A violinist who turns by eleven degrees also carries the violin six centimetres to the side. The pitch stays where it is, but the colour of a held note is never quite still: single thirds of an octave move by one to four decibels. It is heard most on one player holding a long note without vibrato, and hardly at all in a full orchestra. Only lines of up to three players move, and a cello and a bass, which stand on a spike, hardly do. The sizes are those measured on performing musicians (Ackermann, Böhm, Brinkmann and Weinzierl, Acta Acustica 105, 2019). It needs one of the buildings, not a plain box.

## A building of your own

Copy a hall and change one line. Everything is metres from the conductor: right, back towards the players, up from the stage. The audience is therefore at negative `y`.

```
walls -10 10 -35 11.5 -1 16.5 plaster        left right rear back floor ceiling, and what they are made of
ceiling coffers                              or floor; paint NAME MATERIAL does the same for any one surface
balcony left -10 -8 -35 -1 3 3.4             left right front back bottom top; riser, audience and block are written alike
canopy cloud 0 -4 9 12 8 5 wood              hung flat: middle x y z, wide, deep, tilt in degrees
panel screen 6 9 2 3 4 20 wood               standing: middle x y z, wide, high, turned in degrees
material felt 0.1 0.2 0.4 0.6 0.7 0.7 0.7 0.1 0.1 0.2 0.3 0.3 0.4 0.4     shares taken, then shares scattered, 125 Hz to 8 kHz
chair violin 3 -4 2.5                        a chair moved from where it usually is
microphone main ball 0 -1 3.5 0 5 1 0 0      kind, place, what it looks at, decibels left and right; the first one replaces the usual five
seat 1 0 -10 0.2                             where the hall is measured and a listener can sit
air 21 50                                    Celsius and percent
```

`ichor hall words` lists every line, every material and every word above.

```
hall my.hall ring 1.9        in a song: a building file is used like a name, with the same words after it
```

## For an agent, step by step

Every command prints plain lines and gives back 0, or 1 when it refused or when `check` found something. A change that does not make sense is refused and the file stays as it was.

```
$ ichor hall list                                  the halls that have a name
$ ichor hall copy HALL clear.hall                  a file of your own
$ ichor hall show clear.hall                       every thing in it, by a name that stays the same
$ ichor hall check clear.hall
nothing to complain about in clear.hall
```

The goal here is a drier hall that is still warm. Lower the ceiling:

```
$ ichor hall set clear.hall walls ceiling 14
walls             left=-10 right=10 rear=-35 back=11.5 floor=-1 ceiling=14 material=plaster
expected: the air 15077 to 12752 m3, what takes the sound 1267 to 1234 m2, ring 2.09 to 1.89 s, bass over middle stays 1.13, strength by 0.1 dB
measured:
                     before   after  change
ring, s                2.07    1.80   -0.27  drier
early ring, s          1.99    1.73   -0.27  cleaner while playing goes on
bass over middle       1.11    1.16   +0.05  too little to hear
clarity C80, dB        -1.5    -0.9    +0.6  too little to hear
...
```

What was expected comes from a quick count of rays; what was measured from the full sound at every seat. "Too little to hear" means less than the smallest difference listeners notice (ISO 3382-1).

```
$ ichor hall compare HALL clear.hall                               the whole way from where you began
$ ichor hall try HALL clear.hall my.song both.wav 60 75            the same seconds in both, equally loud, one after the other
$ ichor hall add clear.hall canopy cloud 0 -4 9 12 8 5 wood        put something in
$ ichor hall remove clear.hall cloud                               take it out again
$ ichor hall set clear.hall walls ceiling 2
clear.hall is as it was: microphone left at -1.0 0.0 3.2 is outside the walls or inside something solid: move it
```

`try`, `compare`, `measure` and `check` also take a hall with changes, in quotes: `ichor hall compare HALL "HALL ring 1.7"`. When you find words that do it, use them; when you need a shape, use a file.

### The ways a sound takes, for drawing

`paths` gives every way from one chair to the microphones that a listener could notice, the straight one first: how strong it is, then every stop with its name, its time and its place. A program can call `Room.crossings` for the same.

```
$ ichor hall paths HALL oboe 1
# way DECIBELS, then for every stop: NAME MILLISECONDS RIGHT BACK UP
way 1.0  player 0.00 0.50 6.00 1.10  listener 18.55 0.00 0.00 3.20
way -5.2  player 0.00 0.50 6.00 1.10  stage.top 5.51 0.37 4.47 0.00  listener 21.52 0.00 0.00 3.20
...
```

Decibels are against the straight sound with nothing in its way. The names are those of `ichor hall show`. Ways touch up to three surfaces, arrive within 120 ms of the straight one, and are stronger than -36 dB; what comes later is too dense to draw. The listener is the place between the two middle microphones, or the head when the hall is heard from a `seat`.

## How it is worked out

The straight sound and up to three mirrored echoes are exact, with bending round edges. Everything later comes from rays that lose what each surface takes, and everything below 110 Hz from solving the waves themselves. The answers are kept in `rooms/`, in the folder `ICHOR` names or the one you are in; delete it and they are worked out again.

## Limits

A building is a box with square things in it: no curved or leaning walls, except hung canopies. Materials are textbook averages, not measurements of one place. `drums` and other things that send sound everywhere hardly change when they are turned. Only the nearest echoes follow a player who moves.
