# Ichor

In Greek myth, ichor is the blood of the gods. Here it is a library for making music, written in Blood.

You write a piece as plain text. A critic reads it and says what is wrong. An orchestra plays it, in a hall, and every string, pair of lips and drum skin is worked out from how it moves. No recording is ever in the sound. Then an ear tells you what a listener would notice, for writers who cannot hear.

You need [Blood](https://github.com/anomalyco/blood) 0.0.22.

```
git clone https://github.com/G9Pedro/ichor-audio
cd ichor-audio
blood build ichor.main --release -o ichor

./ichor check orchestra/songs/second-cup.song
./ichor play  orchestra/songs/second-cup.song cup.wav
./ichor judge cup.wav
```

`play` also reads `second-cup.desk`, the mixing notes beside the song, if there is one. The first time a wind player meets a new note they practise it, which takes a while; what they learn is kept in `habits/`.

## The three parts

| | |
|---|---|
| [composer](composer/README.md) | the notation, the critic, and the players who turn a score into a performance |
| [orchestra](orchestra/README.md) | the instruments, the hall, the microphones and the final level |
| [ear](ear/README.md) | loudness, pulse, harmony, what leads, what grates, and what to fix |

Each is its own package, so a program can use one without the others. `ichor composer ...`, `ichor orchestra ...` and `ichor ear ...` reach everything they can do.

## Finished pieces

`orchestra/songs/` has whole tracks to read, play and change. `composer/songs/` has small ones to learn from, and `composer/craft/` has notes on writing.

## What to trust

The ear reports what listeners tend to notice. It cannot tell whether a tune is good or whether anybody will be moved. Its scores missed audible distortion once. If a person says something sounds wrong, believe the person.

## Licence

MIT. The pieces in the two `songs/` folders are covered by it too.
