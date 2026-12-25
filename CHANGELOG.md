# Changelog

What changed in Ichor, newest first.

## Unreleased

### Highlights

- **One command from a page of text to a finished recording:** `ichor play` reads a song, has it performed, and records it in a hall, with every sound worked out from how the instrument moves.
- **A critic that reads the score and an ear that listens to the sound:** both say where, what a listener would notice, and what to try.
- **Open for contributions:** a guide, issue forms, and checks on every pull request.

### Command line

#### Fixes

- `ichor play` says so when a `.desk` beside the song cannot be read, instead of playing without it.
- Songs, desks and cue files that are not plain text are named as such.
- `ichor ear real` lists the recordings it had to leave out, and says when a folder cannot be looked into.

### Composer

#### Fixes

- A comment in front of the `=` of a cell no longer stops the reader, and a cell without a name is refused in words.
- `tune: rest // why` is a rest.
- A drum stroke in a part that plays notes is refused and left out. It used to be refused and played.
- D03 can be heard: six or more crescendos that all arrive are now named. The rule could never fire before.
- U04 compares a section with the last one heard, also when a silent section stands between them.
- H08 counts 21st, 22nd and 23rd.

### Code

#### Improvements

- The composer, the ear and the command follow Blood's style guide: long files are split by subject, everything is marked `pub` or `priv`, and the linter finds nothing. What they write and what they report stay the same.
