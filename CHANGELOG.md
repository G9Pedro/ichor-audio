# Changelog

What changed in Ichor, newest first.

## Unreleased

### Highlights

- **One command from a page of text to a finished recording:** `ichor play` reads a song, has it performed, and records it in a hall, with every sound worked out from how the instrument moves.
- **A critic that reads the score and an ear that listens to the sound:** both say where, what a listener would notice, and what to try.
- **Films of a piece:** `ichor film` draws one from the notes, as rain on a dark sea, ink on paper or an eye, in four shapes.
- **19 finished tracks:** pieces for orchestra, music for launch videos and film cuts, with the mixing notes for each. [Songs](orchestra/songs/README.md) lists them.
- **Open for contributions:** a guide, issue forms, and checks on every pull request.

### Command line

#### Features

- `ichor hall` looks at a hall, changes one thing in it, says what to expect, and then measures it. `ichor hall try` plays the same seconds of a song in two halls, and `ichor hall paths` gives the ways a sound takes, for drawing.
- `ichor film SONG.song OUT.mp4` draws a film with sound, on a Mac. `--look` is `water`, `ink`, `iris` or `all`, `--format` is `vertical`, `portrait`, `square`, `landscape` or `all`. `ichor eye` has the rest: stills, sheets, short cuts, a count of flashes, and looks of your own. [Eye](eye/README.md) shows how.
- `ichor tone SONG.song` says what the tone lines of a song do to its parts, octave by octave.
- `play`, `tone` and `hall try` take a line of a desk as a flag, for once: `--hall "ROOM ring 1.2" --tone "vsolo warm"`.

#### Improvements

- A line in a `.desk` wins over the same line in the song. The song used to win.
- `ichor orchestra clap HALL` prints the same table as `ichor hall measure HALL`.

#### Fixes

- `ichor play` says so when a `.desk` beside the song cannot be read, instead of playing without it.
- Songs, desks and cue files that are not plain text are named as such.
- `ichor ear real` lists the recordings it had to leave out, and says when a folder cannot be looked into.

### Composer

#### Features

- `hall` takes a building file and changes: `hall HALL ring 1.8 audience half`.
- `feel pocket` plays like a band that knows each other, on a clock that does not bend, and `swing 58` lets every second sixteenth come late.
- Glockenspiel, sleigh bells and the 23 players of the band can be written for.

#### Fixes

- A comment in front of the `=` of a cell no longer stops the reader, and a cell without a name is refused in words.
- `tune: rest // why` is a rest.
- A drum stroke in a part that plays notes is refused and left out. It used to be refused and played.
- D03 can be heard: six or more crescendos that all arrive are now named. The rule could never fire before.
- U04 compares a section with the last one heard, also when a silent section stands between them.
- H08 counts 21st, 22nd and 23rd.

### Orchestra

#### Features

- **A building instead of a room:** walls, balconies, steps and people decide the first echoes, the tail and the lowest octave, for every chair. A hall can be changed with a few words or built from a page of text. [HALL.md](orchestra/HALL.md) shows how.
- **Players hear each other:** they tune, time and balance a little to one another, and free strings and drums ring along. Every song sounds different from before. `together 0` and `ringing 0` turn this off.
- **A band:** drums, cymbals, hands, electric bass and guitar with their amplifiers, an electric piano and five synthesisers. Each is worked out from how it moves or how it is wired, and each has a channel at a desk with places, rooms, echoes, amplifiers and room made for the kick. [BAND.md](orchestra/BAND.md) shows all of it.
- Glockenspiel and sleigh bells.
- `sound swell` rolls a hanging cymbal up to a moment. It opens upwards as a real one does, because the high shapes are fed by the low ones.
- `tone` makes a part warmer or brighter by moving the player, the microphone and the bow, and `equaliser` is there too.
- **Sounds for films that are simulated too:** eleven things that are not instruments, from big drums to a coin settling on a table. `sound glass 3:1 0.9` in a song puts one on a beat, in the same hall as the players. [SOUNDS.md](orchestra/SOUNDS.md) lists them.
- `moving 1` lets single players sway as they play. It is off unless a page asks for it.
- `ichor orchestra begins WHO` shows how bowed notes start against recorded ones, and `ichor orchestra evenly WHO` how even the loudness is from low to high.
- `ichor orchestra faults` also counts bowed notes that speak late, and names the first notes that miss.
- The rooms from before are kept as `BOX-SMALL`, `BOX-ROOM`, `BOX-HALL` and `BOX-CATHEDRAL`.

#### Improvements

- Bowed notes speak sooner, above all on the cello and the bass, and are even in strength from low to high. Every player has a wooden box of their own.
- **Strings that never choke:** a loud bow presses only as hard as the string can carry, and leans in once the note runs. Loud low notes of the cello and the bass used to growl and sound flat; four in five of those are gone. The boxes of all four were tuned to recordings again.
- Every note of the clarinet, flute, oboe, bassoon and horn is checked: right octave, soon enough, and as loud as its neighbours.
- **Brass closer to life:** horns, trumpets and trombones have the ground note recorded ones have, and a held note swells and gives like a person's instead of standing still. The trumpet's tone is off by half as much as before.
- Players in a wind section each hear "in tune" a few hundredths of a semitone apart and wander a little. Two horns no longer cancel each other's ground note for a second at a time.
- Flute, clarinet and bassoon were tuned again to recordings.
- A finished recording never stands taller than -1 dB, also between the samples.
- A piano's three strings pull on one bridge, so a note falls fast at first and then rings on. Piano, harp and plucked strings were tuned again.
- The bowed cymbal and the big drums of `sound` were rebuilt from recorded ones: the cymbal hisses and sings instead of humming one chord, and a drum rings about twice as long.
- The mixes of the songs here follow the new balance. A song of your own may want its winds a few decibels up.

### Code

#### Improvements

- All parts follow Blood's style guide: everything is marked `pub` or `priv`, every public item says what it is, and the linter finds nothing. What they write, play and report stays the same.
