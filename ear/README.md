# Ear

A listener for programs that cannot hear. It reads a WAV file and says, in plain words with numbers and times, what a
person would notice in it: how loud it is, what leads, where the beat is lost, what clashes, what surprises, what is too
much, and where a shiver could come. Written in Blood. The one dependency, `audio`, only decodes WAV files.

It is one of the three parts of [Ichor](../README.md).

It reports what listeners tend to notice. It does not hear emotion, and it does not know if a tune is good.

## Build and test

    blood pkg lock
    blood test ear
    ./ichor ear selftest

All tests use made-up sounds with known answers. To also check real players, set `EAR_REFERENCES` to a directory of WAV
files, each one note by one instrument, and run `blood test ear`.

## Commands

    ichor ear hear FILE.wav [--cues FILE] [--every SECONDS]
    ichor ear picture FILE.wav OUT.png [--cues FILE] [--from TIME] [--to TIME]
    ichor ear judge FILE.wav
    ichor ear compare A.wav B.wav
    ichor ear real PERFORMANCE.wav --like DIR_OR_PREFIX
    ichor ear selftest

* `hear`: the whole, the parts, then a line for each bar (or every two seconds when there is no clear beat).
* `picture`: the same as one image, 2400 pixels wide, all lanes on one time axis.
* `judge`: scores, what works, what to fix first, where, and what to change.
* `compare`: what a listener would say is different, biggest first, in just noticeable steps. Under one step is left
  out. It also says if both could come from one record.
* `real`: how far a played note or phrase lies from real players of the same instrument, trait by trait.

A cue file has one cue a line, `12.5 door opens` or `1:02.5 landing`. Lines that start with `#` are skipped.
Exit codes: 0 done, 1 a check failed, 2 it could not be done.

As a library: `Sound.read`, `listen`, `Heard.say`, `Heard.picture`, `judge`, `compare`, `touches`, `against`.

## What the numbers mean, and how far to trust them

Playback level is not in a file. The ear assumes a full scale sine in both ears is 92 dB SPL, a fairly loud room. Played
softer, bass and quiet detail matter less than it says.

| Number | Meaning | Trust |
|---|---|---|
| loudness, sones | twice the number is twice as loud; 1 is a 1 kHz tone at 40 dB | High for tones: within 5 parts in 100 from 40 to 80 dB at 1 kHz, and up to 21 in 100 high on the 40 phon contour from 100 Hz to 8 kHz. Dense sound grows a little too slowly with level. |
| sharpness, acum | dark to bright; 1 is a 1 kHz tone at 60 dB, full mixes sit near 1.2 to 1.8 | High |
| roughness, asper | fast flutter, 20 to 150 a second; over 1 is gritty | Good for tones, fair in a mix |
| width, 0 to 1 | how little the two ears share | High as a measure, fair as a feeling of space |
| pulse, 0 to 1 | how surely a foot would tap | Good. Free music scores low and may be fine. |
| tempo | beats a minute | Good up to a factor of 2, 3 or a half, as with people. The next likely tap is also given. |
| key and chords | best match, and its lead over other keys | Good for plain harmony; weak for open fifths, drones and clusters |
| strands | groups of registers that move on their own; people follow about three | Fair. Parts that sound alike and overlap are undercounted: six such parts read as about 2.7. Noise is overcounted. |
| foreground, 0 to 1 | how clearly a line, a beat or a texture stands out | Fair |
| surprise, 0 to 1 and over | how unlike what earlier passages led to | Fair; only knows this one piece, not a listener's past |
| tension, 0 to 1 | loudness, height, dissonance, density and rise together | Low to fair; read its direction, not its value |
| shiver chance, 0 to 1 | known triggers, weighed | Low. It ranks moments inside a piece. It says nobody was moved. |
| scores, 0 to 100 | bounds where each thing starts and stops to matter | See the trust printed next to each. Use them to compare versions of one piece, not as a mark for art. |
| distance in `real` | 1 is a typical real note against the others | Good against 20 or more notes of the same instrument and way of playing, dry, one player at a time |

`judge` lists what it cannot judge under every verdict. The most important: two pieces with the same faults and virtues
score the same even if one is loved and one is not.

## Limits

* Bells: found when several long partials fit no harmonic series. A bell buried in a full chord can be missed.
* Subs: more than 76 dB below 41 Hz at the assumed level. Lower notes of a bass instrument count.
* Copied notes: found when nothing else sounds over them. Reverb or other parts can hide them.
* `hands` in a full mix is weak evidence. Use `real` on each player alone instead.
* `real` does not know a wrong instrument from a wrong player: both are far away. A room louder than the player spoils it.
* Under 12 seconds there is no form to speak of; cohesion and key are then guesses.

## Sources

Loudness: Moore, Glasberg and Baer 1997; ANSI S3.4-2007; ISO 226:2003; Glasberg and Moore 1990 (ear filters) and 2002
(loudness over time); Terhardt 1979 (upward masking). Sharpness: DIN 45692; Traunmueller 1990 (Bark). Roughness: Zwicker
and Fastl, Psychoacoustics. Dissonance: Plomp and Levelt 1965; Sethares 1993. Pitch: Terhardt 1982; Klapuri 2006; Salamon
and Gomez 2012. Chroma and key: Gomez 2006; Krumhansl and Kessler 1982; Harte 2006. Onsets: Boeck and Widmer 2013. Pulse:
Parncutt 1994; Ellis 2007; Lartillot 2008. Density and streams: Huron 1989; Bregman 1990. Form: Foote 2000. Tension:
Farbood 2012. Shivers: Sloboda 1991; Panksepp 1995; Guhn 2007; Grewe 2007; Cheung 2019. Sound against picture: ITU-R
BT.1359. Just noticeable steps: Zwicker and Fastl; You and Jeon 2008; ISO 3382-1; Drake and Botte 1993. Players: Seashore
1932; Grey 1977; Prame 1994; McAdams 1995 and 1999; Verge 1995; Schoonderwaldt 2009. Test bell: after Risset 1969.

These are the ideas the measures follow. The code is original and simplified in places; constants were set on the
standard reference sounds in `src/selftest.blood`. Steps marked `*` by `compare` are guesses.
