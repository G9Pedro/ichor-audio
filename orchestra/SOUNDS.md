# Things that are not instruments

Launch films and trailers need more than an orchestra: something goes past, a pane breaks, a switch goes over. These are made the way the instruments are, from what things are made of and how they are moved. There are no recordings in them, and they happen in the same hall as the music, on its beat.

## In a song

Inside a section, by bar and beat. Give as many places as you like, then how hard from 0 to 1, then its own words.

```
section thrown bars 3
  sound drum 1:1 1:1.75 1:2.5 0.9 count 5
  sound crate 1:2 1:4 1.0 wide 0.7
  sound pass 2:1 0.7 way -1
  sound spin 3:4.7 0.8 long 3
```

In a `.desk` or a page for the orchestra it is the second instead: `sound glass 14.5 0.9`.

The place is always the moment that matters to a picture. A blow lands on it, something passes nearest on it, and whatever grows ends on it.

## What there is

| name | what happens | its words, and what they are if you say nothing |
|---|---|---|
| `drum` | big drums struck with sticks | `count 1` players, `tune 74` hertz |
| `pass` | something thrown through the air | `thick 0.03` metres, `speed 42` metres a second, `near 1.6` metres, `before 0.45` and `after 0.35` seconds, `way 1` left to right or `-1` |
| `glass` | a pane breaks and falls | `wide 0.9` and `high 1.1` metres, `count 130` pieces |
| `wind` | a ratchet is wound up | `long 2` seconds, `from 7` and `to 60` clicks a second |
| `spin` | a heavy disc settles on a table | `long 3` seconds |
| `switch` | a switch goes over | `size 1`, `held 0` seconds until it goes back |
| `crate` | a wooden crate is put down | `wide 0.45` metres |
| `stone` | a stone block is put down | `wide 0.35` metres |
| `creak` | a heavy door on a dry hinge | `long 1.8` seconds |
| `sing` | a cymbal under a bow | `long 3` seconds |
| `swell` | a hanging cymbal rolled with soft mallets, louder and louder | `long 3` seconds, `ring 3` seconds until a hand stops it; `ring 0.06` stops it at once |

All but `drum`, `pass` and `glass` also take `side`, from -1 on the left to 1 on the right.

`mix glass 3 -6` in the desk moves all of one kind by decibels, and sets its close microphone. `STEMS=DIR` writes each kind to a file of its own, like the parts.

`ichor orchestra sound OUT.wav 2.5 glass 0.1 0.9` makes one by itself, with no hall around it. Without words it lists what there is.

## What is worked out

- **Blows** (`drum`, `crate`, `stone`, `switch`, `wind`, the pieces of `glass`): two things press into each other and spring apart, so a harder blow is shorter and brighter, not only louder. What rings afterwards follows from size, thickness and stuff.
- **Drums** start a little high when they are struck hard, because the skin stretches, and fall into their note. Several players never quite agree.
- **Rubbing** (`sing`, `creak`): a thing sticks to the bow or the hinge, is dragged along, and slips.
- **Air** (`pass`): eddies peel off behind the thing with a tone that follows its speed, and its rush grows with the cube of it. The pitch falls as it goes by because the sound left it earlier than you hear it.
- **A coin** (`spin`) rolls round faster as it lies down, and stops all at once.

## Using them well

Use few, and give each a reason. A sound that carries the beat, or answers the tune, belongs to the piece. One laid on top to make it exciting is noticed as that. Let the hall go quiet before the one that matters.
