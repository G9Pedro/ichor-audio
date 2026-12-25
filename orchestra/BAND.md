# The band

An orchestra shares one room. A band is recorded close, each player on a channel of their own, and put together at a desk. Both can play in one song: the orchestra sits in its hall, the band comes out of the speakers in front of it.

Nothing here is a recording. A drum is a skin over a shell, a cymbal is a bronze plate with some hundreds of ways to ring, a guitar is a steel string over a magnet and then an amplifier, and a synthesiser is its circuit.

## Who is in it

| name | what it is |
|---|---|
| `kick` `backbeat` `crossstick` | bass drum, snare, and the stick laid across its rim |
| `hat` `halfhat` `openhat` `foothat` | the two small cymbals: shut, half open, open, closed with the foot |
| `ride` `ridebell` `crash` | the large cymbals |
| `lowtom` `hightom` | toms |
| `claps` `snaps` `shaker` | hands, fingers, beads; `claps 6` is six people |
| `ebass` `guitar` | electric bass and guitar, chords strummed down and up |
| `epiano` | hammers on steel tines in front of a magnet |
| `synthbass` `synthpluck` `synthpad` `synthbrass` `synthlead` | a low line, short notes for patterns, a bed, a stab, one voice that sings |

An open hat rings until the next `hat`, `halfhat` or `foothat` shuts it.

## In a song

```
title "Small hours"
key A minor
tempo 96
feel pocket
swing 56

cell walk = 1s 1s 5,s 1e 3s 4s 5s

part feet  = kick as drum
part snare = backbeat as drum
part hats  = hat as drum
part low   = ebass octave 2 as bass
part keys  = epiano octave 4 as colour

section one bars 4
  chords | Am7 | Fmaj7 | C | G |
  feet:  | mf xq. xe xh | ... |
  snare: | mf rq xq^ rq xq^ | ... |
  hats:  | mp [s: x^ x x^ x]*4 | ... |
  low:   | mf walk walk | ... |
  keys:  | mp @1+@3+@5+@7h. rq | ... |
```

`feel pocket` keeps the clock still and leaves a few thousandths of a second between the players, as in a band that knows each other. `swing` says where the second of two sixteenths falls inside their eighth: 50 is even, 58 leans, 67 is three in the time of two.

## At the desk

Write these in the `.desk` beside the song. A name also covers every part that begins with it and a dot.

| line | what it does | if you say nothing |
|---|---|---|
| `mix keys -2` | louder or softer, in decibels | 0 |
| `pan keys 0.3` | from -1, left, to 1, right | drums as the drummer has them, guitar left |
| `near claps -8` | how much goes into a small live room; -99 is none | a little for drums, none for synths |
| `far lead -14` | how much goes into a hall | snare, toms, keys and most synths |
| `duck bed 6` | steps back this far whenever the kick lands | bass, pad and keys a little |
| `drive low 3` | how hot it is recorded, 0 clean to 10 bent | up to 2 |
| `echo keys 0.375 0.35 -12` | comes back after so many seconds, keeps that share each time, at that level | none |
| `cut keys 180 9000` | nothing below or above | nothing below what the part needs |
| `amp guitar bark` | `chime`, `bark`, `roar`, `floor` or `none` | guitar `chime`, bass `floor` |
| `fade keys 0 -20 4 0` | pairs of a second and decibels | none |
| `kit tight` | `tight`, `open` or `big` drums | `open` |
| `glue 0.5` | how firmly the whole band is held together, 0 to 1 | 0.5 |

`tone`, `seat` and the hall change the orchestra only.

`STEMS=DIR` writes every part to a file of its own, and `ONLY=keys` or `WITHOUT=keys` plays one part or leaves it out.

## Limits

The guitar plays chords, lines and muted strings, but does not bend or slide yet. Brushes, slapped bass and wah are missing. The drums, cymbals, hands, bass and guitar were compared with recordings of real ones. The shaker, the electric piano and the synthesisers were not.
