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

### Code

#### Improvements

- The composer, the ear and the command follow Blood's style guide: long files are split by subject, everything is marked `pub` or `priv`, and the linter finds nothing. What they write and what they report stay the same.
