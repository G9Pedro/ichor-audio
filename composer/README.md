# Composer's desk

A plain text notation for orchestral music, a critic that reads the score and says no with reasons, and players that turn it into a human performance. It is made for writers who cannot hear what they write. Everything is Blood, with no other dependency. It is the first of the three parts of [Ichor](../README.md).

```
ichor composer check SONG                  read it and say what is wrong; exit 0 only when it passes
ichor composer play SONG OUT.notes         perform it into a note file for an orchestra program
ichor composer show SONG [--svg OUT.svg]   see it: who plays when, chords, cells, the peak, the cues
ichor composer reduce SONG                 tune, bass and chords only, as a teacher would sketch it
ichor composer hum SONG PART               one line in words
blood test composer                         every check, in a few seconds; run it from the folder above
```

## A complete piece

This is `songs/letter.song`. It passes. One of the tests reads it from this page, so it always will.

```song
// The smallest complete piece: one cell, three players, twelve bars.
title  "Letter"
key    G minor
metre  4/4
tempo  69
hall   ROOM
feel   tender
style  lyrical
seed   3

cell ask = 5,q 1e 2e 4q~ 3q      // a reach, then a lean that gives way

part tune  = violin 1 octave 4 as tune
part floor = cello 6 octave 3 as bass
part under = viola 6 octave 3 as pad

section alone bars 4 phrases 4 "a letter, read once"
  chords | Gm | Eb | Cm | D7sus4 . D7 . |
  tune:  | p (ask) | < (5q.~ 4e 3h) | mp > (2q.~ 1e 6,h) | p (1h~ #7,q) rq |
  under: R*3 | rh pp &1+&2h |

section again bars 8 phrases 4+4 "read again, and understood"
  peak 5:1
  allow V08 "the violin is meant to be alone up there"
  lift 5:1
  rit  7:1 8:4 0.7
  chords | Gm/Bb | Eb | Cm . Cm/Bb . | F/A . D7/F# . | Gm | Ebmaj7 | Cm6 . D7 . | Gm |
  tune:  | mp < (ask) | mf (6q. 5e 3h) , | mp < (1q 2e 3e 5q~ 4q) | mf < (3h~ 2q) 5q | f > (2'q.~ 1'e 5h) | mp (6h 5q) 3q | p > (4q 3e~ 2e 1q~ #7,q) | pp 1w |
  floor: | p < @b,w | mp @b,w | p < @b,h @b,h | mf < @b,h @b,h | f > @b,w | mp @b,w | p > @b,h @b,h | pp @b,w |
  under: | pp < &1+&2+&3w | p &1+&2+&3w | pp < &1+&2+&3h &1+&2+&3h | p < &1+&2+&3h &1+&2+&3h | mf > &1+&2+&3w | p &1+&2+&3w | pp > &1+&2+&3h &1+&2+&3h | pp &1+&2+&3w |
```

## The loop to follow

The critic is a guard against dull and broken work. It cannot find beauty, and a score of ten is not the aim.

1. **Decide.** One feeling, one picture, one secret. Write them in the section descriptions. `craft/SKILL.md` has the method.
2. **Tune first.** Write one cell of three to six notes, and the whole tune over its chords and bass. Nothing else yet.
3. **Look at it bare.** `reduce` and `hum tune`. If tune and bass alone say nothing, more players will not help. Rewrite now, while it is cheap.
4. **`check`.** Fix errors from the top of the list. Each one says what a listener would feel and what to do. Change the music, not the marks: taking a `~` away to silence L01 leaves the sour note where it was.
5. **Add players.** Write tune and bass above the pads, so `&1+&2+&3` can keep out of their way. Give every player a reason to be there and a reason to stop. `check` again after each one.
6. **`show`.** Look for the shape: empty places, one peak, a cell that comes back changed. If all rows are grey all the time, cut.
7. **Warnings.** Fix them, or keep one on purpose with `allow RULE "reason"`. If the reason does not fit in one sentence, fix the music. Hints are chances missed; take the ones that serve the piece.
8. **`play`,** render it, and check the sound itself: levels, cues, balance. The critic reads paper, not sound.
9. **Let a person listen,** and believe them over the critic.

## The notation on one page

`//` starts a comment. Settings and players come first, then sections.

```
title "Lantern"          key D minor            metre 3/4 (or 6/8, 4/4, 5/4 ...)
tempo 84                 beats a minute; in 6/8 a beat is a dotted quarter
hall HALL                SMALL ROOM HALL CATHEDRAL, and changes like: hall HALL ring 1.8 audience half
feel tender              how freely they play: strict natural tender driving noble restless pocket
swing 56                 where the second of two sixteenths falls: 50 is even, 67 is three in the time of two
seed 11                  same seed, same performance
style lyrical            lyrical dance hymn minimal groove: decides which rules apply
target tears             tears rage love joy awe: asks for the means that feeling needs
allow H09 "why"          break one rule on purpose, here or inside one section
length 34                the longest it may last, in seconds
cue 17.2 turn "Lit"      a moment in the picture; the critic wants something to happen there
cell call = 5,e 1e 2q. 3e                     a motif with a name
part tune = violin 12 octave 4 as tune + flute 8va     who plays: number, style, octave, job, doublings
```

**Notes** are written pitch, then length, then marks, with a space between notes.

| write | means |
|---|---|
| `5q` `#4e` `b6h` | scale degree, a quarter, eighth, half. `1` is the tonic in the part's octave |
| `5,q` `1'q` | an octave down, an octave up |
| `Bb4q` `F#5e.` | a named note |
| `@1q` `@3` `@5` `@7` `@9` `@b` | a tone of the chord of the moment (`@b` its bass). It cannot clash |
| `&1+&2+&3h` | voices 1 to 3 of a pad the desk voices for you, moving as little as possible. Write the tune and bass lines above it in the file, so it can avoid them |
| `1+3+5h` | notes together |
| `1,/1'h 1'q` | a run or sweep up the scale from low 1 to just under high 1; then write where it lands |
| `w h q e s t`, `.`, `e3` `s5` | whole to thirty-second, dotted, triplet, five in the time of four. No length means the same as the last |
| `rq` `R` `R*3` | rest, whole-bar rest, three bars of rest |
| `_q` | hold the last note a quarter longer (also over a bar line or into the next section) |
| `[s: 1 3 5 . _ 3]*2` | a grid: every word lasts a sixteenth, `.` rests, `_` holds; twice |
| `%` `%*3` `...` | repeat the last bar, three times, or until the section ends |
| `xq` `Xq` `oe` | drum strokes: plain, strong, ghost |
| `(5q 4e 3e)` | slur: one bow, one breath |
| `,` (alone) | breathe |
| `=>oboe` | the line passes to that part |

Marks after the length: `!` outside the key on purpose, `~` a leaning note (must give way by step), `>` accent, `^` strong accent, `*` cut short, `-` pressed, `?` ghost, `$` rolled chord, `=` roll or tremolo.

Loudness: `ppp pp p mp mf f ff fff`, and `<` or `>` standing alone to grow or fade until the next one: `p < 1q 2 3 f 5h`.
Manner: `arco` `pizz` `spicc` `trem` `roll` `felt`, and `warm` or `cold` (no vibrato). Both last until changed.

**Cells** can be turned where they are used: `call+2` `call-1` (scale steps), `call'` (octave), `call[1..3]` (some notes), `call.inv` `.retro` `.aug` `.dim`, `call.to(1)` (another ending), `call.seq(-1,3)` (three times, each a step lower), `call.fit` (moved onto the chord), `call*2`. They chain: `call+2.inv[1..3]`.

**Sections**

```
section lit bars 8 at 17.2 phrases 4+4 "somebody opens the door"
  lead tune                       which parts carry the tune
  chords | F | C/E | Bb . C |     one word shares the bar evenly, a dot adds a beat; or lengths: Dm:e. C:e. A7:q
  tune:  | ... |                  every bar must add up; notes before the first bar line are a pickup
         | ... |                  a line that starts with | carries on
  horns@5: | ... |                starts at bar 5
  drums: rest
  key F major    tempo 96    metre 6/8    pulse 3+3+2+3+3+2      (pulse is in sixteenths)
  rit 7:1 9:1 0.7     accel 3:1 5:1 1.2     fermata 8:3 1.6     tempo 5:1 96
  lift 5:1            everybody is silent for a moment before bar 5
  land 3:1 "Lit"      this beat falls exactly on that cue
  sound glass 3:1 0.9  something happens in the hall, as hard as that: see orchestra/SOUNDS.md
  peak 6:1            where you mean the high point to be
  allow RULE "why"    break one rule here on purpose
section again like dusk          a copy; write only the lines that change
```

`at 17.2` places the section on that second exactly; the music before it is stretched a little, and the critic says no if it would be heard. A part in chord tones or drum strokes that a new section does not mention **keeps going** with its last bar over the new chords. Stop one with `NAME: rest`, or all with `others rest`.

**Players:** violin viola cello bass, horn trumpet trombone tuba, flute oboe clarinet bassoon, piano harp marimba glock, timpani bassdrum snare cymbals tambourine woodblock sleigh. **A band:** kick backbeat crossstick hat halfhat openhat foothat ride ridebell crash lowtom hightom claps snaps shaker, ebass guitar epiano, synthbass synthpluck synthpad synthbrass synthlead; see [orchestra/BAND.md](../orchestra/BAND.md). That is everybody; ranges and weights are in `src/players.blood`. **Jobs:** tune counter inner bass engine pad colour drum. The job decides which rules a part is held to.

## What the critic says

```
ERROR  L01 unresolved  line 20:35  one 2:3, tune
    G5 leans on F as a ninth and then goes a fourth away to D5: the ache is asked and never answered
    fix: follow it by step with F5 or A5
```

Line and column in the file, then section, bar and beat, and the part. Errors fail the score. Warnings lower its marks. Hints are ideas. `kept` lists what you allowed, with your reasons. The first letter of a rule says what it is about:

| | |
|---|---|
| L H | leaning notes, wrong notes, chords, loops, surprise |
| V | parallels, bass line, mud, holes, inner voices |
| M | the tune: range, leaps, rhythm, breath, sequences, top note |
| I | instruments: range, hands, bow, balance after Rimsky-Korsakov, buried tunes, brass entries |
| D P S | loudness, phrases, breath, silence, one peak, seams between sections |
| U | the cell: present, growing, and sections that differ |
| R | pulse and motors |
| C | picture cues, stretched time, length |
| K | deep hums and tolling, which cheap film music leans on |
| T | what the stated target asks for |

Rules and thresholds follow `craft/rules.txt`, with the reasons in `craft/psychology.md` and `craft/passages.md`.

## How the players play

`play` is seeded: the same score gives the same file, byte for byte. Tempo arches over phrases and slows at their ends; the last slowing follows a runner coming to a stop. The tune sounds a little before what lies under it. A leaning note is louder and a touch longer, and its answer is let go. Timing drifts like a person, it does not shake. Vibrato follows loudness and length. Everybody lifts together before a big arrival. Cues and `land` marks stay exact, and the music between them bends to fit. `feel` scales all of this; `strict` nearly turns it off.

The note file:

```
hall HALL                                 with whatever the song says after it
length SECONDS
cue SECONDS NAME
lift FROM TO                              silence for everybody
part ID INSTRUMENT STYLE SEATS            style: long short pluck hit roll felt
n START MIDI LENGTH LOUD_START LOUD_END SLUR VIBRATO
```

Loudness runs 0 to 1 and stands for about 40 dB. Slur is 0 or 1, vibrato 0 to 1.5. A wind or brass part has one note at a time; a chord is split into parts named `horns.horn.1of2`. `roll` on strings means a bowed tremolo. Drums without pitch use one number each: bassdrum 36, snare 38, cymbals 49, tambourine 54, woodblock 76.

## As a library

```
let song = composer.read_song(text)          // never fails: mistakes are remarks in song.remarks
composer.criticise(mut song)                 // adds the critic's remarks
if song.passes() { let notes = composer.perform(song).text() } else { let why = song.report() }
```

`song.show()`, `song.svg()`, `song.reduce()` and `song.hum(part)` give the other views.

## Limits

- The critic judges the page, not the sound. Balance and buried tunes are estimates from range, loudness and numbers of players.
- It knows tonal harmony with chord symbols. It cannot judge atonal music, and without chords most of L and H stay silent.
- Not checked: leans left by a leap across the whole piece, one theme running through several pieces, syncopation amounts, and the performance itself.
- A tune can pass every rule and still be dull.

## Sources

- A. Friberg, R. Bresin, J. Sundberg, "Overview of the KTH rule system for musical performance", Advances in Cognitive Psychology 2, 2006: phrase arches, contrast of long and short, small lengthenings.
- A. Friberg, J. Sundberg, "Does music performance allude to locomotion? A model of final ritardandi derived from measurements of stopping runners", Journal of the Acoustical Society of America 105, 1999.
- N. P. Todd, "The dynamics of dynamics: a model of musical expression", Journal of the Acoustical Society of America 91, 1992.
- R. A. Rasch, "Synchronization in performed ensemble music", Acustica 43, 1979.
- W. Goebl, "Melody lead in piano performance: expressive device or artifact?", Journal of the Acoustical Society of America 110, 2001.
- N. Rimsky-Korsakov, "Principles of Orchestration", 1913: the weights of brass, wood and strings.
- What listeners respond to, and the scores studied: listed in `craft/`.

Music in `songs/`: `letter` and `lantern` were written for the desk. `prelude` is the opening of J. S. Bach's Prelude in C, BWV 846. `chorale` sets a tune by Hans Leo Hassler, 1601, in four parts made for the desk. `slop` is bad on purpose, and the critic must refuse it.
