# Ichor

In Greek myth, ichor is the blood of the gods. Here it is a library for making music, written in Blood.

You write a piece as plain text. A critic reads it and says what is wrong. An orchestra plays it, in a hall, and every string, pair of lips and drum skin is worked out from how it moves. No recording is ever in the sound. Then an ear tells you what a listener would notice, for writers who cannot hear. And an eye draws a film of it, from the same notes.

You need [Blood](https://github.com/anomalyco/blood) 0.0.22.

```
git clone https://github.com/G9Pedro/ichor-audio
cd ichor-audio
blood pkg fetch
blood build ichor.main --release -o ichor

./ichor check orchestra/songs/second-cup.song
./ichor play  orchestra/songs/second-cup.song cup.wav
./ichor judge cup.wav
./ichor film  orchestra/songs/second-cup.song cup.mp4
```

`play` also reads `second-cup.desk`, the mixing notes beside the song, if there is one. The first time a wind player meets a new note they practise it, which takes a while; what they learn is kept in `habits/`. The first piece in a new hall takes longer too, because the hall is worked out from its walls, once for every chair; that is kept in `rooms/`.

To hear a piece somewhere else, or a player differently, say so for once: `./ichor play SONG.song OUT.wav --hall "ROOM ring 1.2" --tone "vsolo warm"`. [HALL.md](orchestra/HALL.md) has every word there is.

`film` takes `--look water`, `ink` or `iris`, and `--format vertical`, `portrait`, `square` or `landscape`; `all` works for both. It needs a Mac.

## The four parts

| | |
|---|---|
| [composer](composer/README.md) | the notation, the critic, and the players who turn a score into a performance |
| [orchestra](orchestra/README.md) | the instruments, the hall, the microphones and the final level |
| [ear](ear/README.md) | loudness, pulse, harmony, what leads, what grates, and what to fix |
| [eye](eye/README.md) | films of a piece: rain on a dark sea, ink on paper, an eye that opens; upright, square or wide |

Each is its own package, so a program can use one without the others. `ichor composer ...`, `ichor orchestra ...`, `ichor ear ...` and `ichor eye ...` reach everything they can do.

## Finished pieces

`orchestra/songs/` has whole tracks to read, play and change. `composer/songs/` has small ones to learn from, and `composer/craft/` has notes on writing.

## What to trust

The ear reports what listeners tend to notice. It cannot tell whether a tune is good or whether anybody will be moved. Its scores missed audible distortion once. If a person says something sounds wrong, believe the person.

## Helping

A clear issue is the best help. If something sounds wrong, say so in your own words; you do not need to know why. [CONTRIBUTING.md](CONTRIBUTING.md) explains how to report, how the parts fit, and how to add an instrument, a rule or a listening check.

These are the weak spots we know of:

- A solo violin or cello is good, but not yet a great soloist. Brass at its very softest is too even.
- Tuba and oboe were set by hand, with no recordings to compare them with. There are no voices and no acoustic guitar.
- The critic knows tonal harmony only, and a dull tune can pass every rule.
- The ear counts too few lines when parts sound alike, can miss a bell inside a full chord, and once missed distortion that anybody could hear.
- The orchestra's code is harder to read than the rest, and the linter still has things to say about it.
- It has mostly been used on one kind of computer, a Mac with Apple silicon. Reports from Linux are very welcome.

## Licence

MIT. The pieces in the two `songs/` folders are covered by it too.
