# Orchestra

An orchestra worked out from how things move, written in Blood. There are no samples in it. Strings are stuck and pulled by bows, lips buzz against a tube, hammers bounce off wires, skins shake, and a hall answers. Everything you hear is computed.

It is one of the three parts of [Ichor](../README.md): `composer` writes the notes, `orchestra` plays them, `ear` listens. `ichor play SONG.song OUT.wav` runs the first two together. To play a page of notes by itself:

```
ichor composer play songs/second-cup.song cup.notes
cat songs/second-cup.desk cup.notes > cup.full.notes
ichor orchestra play cup.full.notes cup.wav
```

## What is modelled

- **Bowed strings** (violin, viola, cello, bass): a string that sticks to the bow and slips, bow speed and force from the player, a wooden body. The bow lands light and leans in, stops on the string in short gaps, and leaves the old string quiet when it crosses to another. Each player knows which notes their own box favours and bows around them. A section is that many separate players, never quite together.
- **Brass** (horn, trumpet, trombone, tuba): lips as a mass on a spring, a tube with sixteen modes, air that steepens into brightness when it is loud, a bell.
- **Reeds and flute** (clarinet, oboe, bassoon, flute): a reed that closes as the breath rises, or a jet of air that crosses a hole.
- **Struck and plucked**: piano, harp, pizzicato, timpani, bass drum, snare, cymbals, marimba, glockenspiel, tambourine, wood block, sleigh bells.
- **A band**: drums, cymbals, hands, electric bass and guitar with their amplifiers, an electric piano and five synthesisers, each on a channel of a mixing desk. [BAND.md](BAND.md) says who is in it and what the desk can do.
- **Players**: wind players practise a note until it speaks quickly and in tune, and keep what they learned in `habits/`, in the folder `ICHOR` names or the one you are in. Delete a file there and that player practises again.
- **The hall**: a building of walls, balconies, steps and people. The first echoes, the tail and the lowest octave all come from the same walls, for every chair. Main, side and close microphones. No instrument can send out a wave its body is too small to push. [HALL.md](HALL.md) shows how to choose a hall, change it, build one, and make a part warmer or brighter.
- **Things that are not instruments**: big drums, something thrown past, glass, a ratchet, a coin, a switch, a crate, a stone, a door, a bowed cymbal, a cymbal swell. [SOUNDS.md](SOUNDS.md) says how to ask for them.
- **Playing together**: every desk hears the others through the hall and tunes, times and balances a little to them, and free strings and drums ring along. Both are on unless the page says `together 0` or `ringing 0`.

## The page it reads

```
hall HALL                     SMALL ROOM HALL CATHEDRAL, or a building file, and changes: see HALL.md
together 1                    how much the players listen to each other; 1 if not written, 0 not at all
moving 0                      players sway a little as they play; 0 if not written, 1 as in life
ringing 1                     free strings and drums ring along; 1 if not written, 0 not at all
tone ID warm                  warm, usual, bright, or a number from -6 to 6: see HALL.md
steady 0.24                   how much of the difference between loud and quiet pages to take back, 0 to 1
mix ID 3 -6                   a part's level, and its close microphone, in decibels; the last line about ID counts
ride 12.5 -4                  the whole room at a moment, in decibels
key 18.25 1.3 900             a key pressed on a keyboard: second, how loud, pitch of the click in hertz
breath 19.99 0.24 0.3         a breath drawn in: the second it ends, how long, how loud
sound glass 14.5 0.9          something that is not an instrument: what, second, how hard, and its own words, see SOUNDS.md
pan ID 0.3                    a player of the band at the desk; also near, far, duck, drive, echo, cut, amp, fade, kit and glue: see BAND.md
early 0.03                    start everything this much sooner, for picture
part ID WHO HOW SEATS         part tune violin long 12
n START MIDI LONG V0 V1 SLUR VIBRATO
```

## Checking it

`blood test orchestra --release` measures pitch, loudness, brightness, the room, and that the same page gives the same sound. `ichor orchestra weigh` compares each player's strength with published levels. `REAL=DIR ichor orchestra match horn long` compares notes with recordings of real players, if you have some.

`ichor orchestra play` ends with one line about its own last stage: how far peaks were turned down, how much the level pumps, and how far below the music anything sits that nobody played. The gain is slow and never bends a wave. If a page is too tall for the loudness asked for, it comes out quieter.

`ichor orchestra faults SCORE.notes` listens to each part alone and dry, for clicks, for notes that miss their pitch, and for bowed notes that speak late. `ichor orchestra begins cello` shows how notes start, out of silence and from every string, against recorded ones, and `ichor orchestra evenly cello` how even the loudness is from low to high. `ichor orchestra tune viola` tries many ways of bouncing the bow against recordings. `ichor orchestra snaps trombone` compares how harsh the top of the brass is.

## Where the numbers come from

Some constants (bells, bodies, attacks) were fitted by comparing single notes with VSCO 2 Community Edition, a CC0 library of recorded instruments. The band was compared with Virtuosity Drums and other recordings given to the public domain. The recordings are not part of this program and never appear in its output. Tuba and oboe had nothing to compare with and were set by hand.

## Limits

A solo violin or cello line is good but not yet a great soloist. Brass at its very softest is a little too even. There are no voices and no acoustic guitar.
