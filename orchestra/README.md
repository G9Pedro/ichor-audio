# Orchestra

An orchestra worked out from how things move, written in Blood. There are no samples in it. Strings are stuck and pulled by bows, lips buzz against a tube, hammers bounce off wires, skins shake, and a hall answers. Everything you hear is computed.

It is one of the three parts of [Ichor](../README.md): `composer` writes the notes, `orchestra` plays them, `ear` listens. `ichor play SONG.song OUT.wav` runs the first two together. To play a page of notes by itself:

```
ichor composer play songs/second-cup.song cup.notes
cat songs/second-cup.desk cup.notes > cup.full.notes
ichor orchestra play cup.full.notes cup.wav
```

## What is modelled

- **Bowed strings** (violin, viola, cello, bass): a string that sticks to the bow and slips, bow speed and force from the player, a wooden body. A section is that many separate players, never quite together.
- **Brass** (horn, trumpet, trombone, tuba): lips as a mass on a spring, a tube with sixteen modes, air that steepens into brightness when it is loud, a bell.
- **Reeds and flute** (clarinet, oboe, bassoon, flute): a reed that closes as the breath rises, or a jet of air that crosses a hole.
- **Struck and plucked**: piano, harp, pizzicato, timpani, bass drum, snare, cymbals, marimba, tambourine, wood block.
- **Players**: wind players practise a note until it speaks quickly and in tune, and keep what they learned in `habits/`, in the folder `ICHOR` names or the one you are in. Delete a file there and that player practises again.
- **The room**: early reflections worked out from the walls, seats and each instrument's own direction, then a tail that dies as the size of the room says it should. Main, side and close microphones. No instrument can send out a wave its body is too small to push.

## The page it reads

```
hall HALL                     SMALL ROOM HALL CATHEDRAL
steady 0.24                   how much of the difference between loud and quiet pages to take back, 0 to 1
mix ID 3 -6                   a part's level, and its close microphone, in decibels
ride 12.5 -4                  the whole room at a moment, in decibels
key 18.25 1.3 900             a key pressed on a keyboard: second, how loud, pitch of the click in hertz
breath 19.99 0.24 0.3         a breath drawn in: the second it ends, how long, how loud
early 0.03                    start everything this much sooner, for picture
part ID WHO HOW SEATS         part tune violin long 12
n START MIDI LONG V0 V1 SLUR VIBRATO
```

## Checking it

`blood test orchestra --release` measures pitch, loudness, brightness, the room, and that the same page gives the same sound. `ichor orchestra weigh` compares each player's strength with published levels. `REAL=DIR ichor orchestra match horn long` compares notes with recordings of real players, if you have some.

`ichor orchestra play` ends with one line about its own last stage: how far peaks were turned down, how much the level pumps, and how far below the music anything sits that nobody played. The gain is slow and never bends a wave. If a page is too tall for the loudness asked for, it comes out quieter.

`ichor orchestra faults SCORE.notes` listens to each part alone and dry, for clicks and for notes that miss their pitch. `ichor orchestra tune viola` tries many ways of bouncing the bow against recordings. `ichor orchestra snaps trombone` compares how harsh the top of the brass is.

## Where the numbers come from

Some constants (bells, bodies, attacks) were fitted by comparing single notes with VSCO 2 Community Edition, a CC0 library of recorded instruments. The recordings are not part of this program and never appear in its output. Tuba and oboe had nothing to compare with and were set by hand.

## Limits

A solo violin or cello line is good but not yet a great soloist. Brass at its very softest is a little too even. There are no voices and no guitar.
