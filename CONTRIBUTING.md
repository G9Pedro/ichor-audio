# Contributing to Ichor

Thank you for helping. **A clear issue is the best way to contribute**, and "bar 5 of this song sounds like a toy" is a good one. Pull requests are welcome too. This page is for people using the website and for coding agents using `gh`.

## Scope and rules

- **The sound is computed.** No recording ever goes into the output, not even a short one or a processed one. Recordings may be used to tune a model or to compare with. Say which ones, and state their licence.
- **All of it is Blood.** Tools and tests too. The one exception is the small shell script that checks hygiene before Blood is installed.
- **Every sound, rule and measure has a reason.** Name the source, or say that it is your own judgement. `OWN` in `composer/craft/rules.txt` means that.
- **Ears win.** If a person says something sounds wrong and a measure says it is fine, the measure is wrong.
- **The same input gives the same output,** byte for byte. If a change alters how existing songs sound, say so.
- **Fail loudly.** An error is handled or reported, never swallowed.
- **Only take what you may.** Code, songs and data from elsewhere need a licence that allows it, and their notices stay.
- **Plain writing.** Short sentences, no em dashes, no paths from your own computer, no secrets, no names of AI models.
- **Security problems** go to https://github.com/G9Pedro/ichor-audio/security/advisories/new, not to a public issue.

Be kind: see [CODE_OF_CONDUCT.md](CODE_OF_CONDUCT.md).

## Set up

You need [Blood](https://github.com/anomalyco/blood) 0.0.22, on a Mac with Apple silicon or on Linux. Linux also needs Clang 16 or newer. We have not tried Windows.

```sh
curl -fsSLO https://raw.githubusercontent.com/anomalyco/blood/v0.0.22/tools/install/install.sh
sh install.sh --version 0.0.22
export PATH="$HOME/.blood/bin:$PATH"

git clone https://github.com/G9Pedro/ichor-audio
cd ichor-audio
blood pkg fetch
blood build ichor.main --release -o ichor
./ichor play orchestra/songs/second-cup.song cup.wav
```

Always build with `--release` when you want to hear something.

## Common local checks

| Command | What it does |
| --- | --- |
| `blood check` | types and ownership, in all parts |
| `blood lint composer ear eye command` | must say `0 lint findings`; the orchestra is not there yet |
| `blood test --release` | everything; add `--timeout 120` on a slow or busy computer. Without `--release` it takes about ten times as long |
| `blood test ear` | one part; also `composer`, `orchestra` or `eye` |
| `./ichor ear selftest` | the ear on sounds with known answers, with the numbers |
| `./ichor check SONG` | what the critic says about a song |
| `./ichor ear compare BEFORE.wav AFTER.wav` | what a listener would notice between two takes |
| `sh .github/scripts/hygiene.sh` | the hygiene rules, on tracked files |

To show that a cleanup changed nothing, play the same song with the old and the new build and compare the two files with `cmp`.

## How the parts fit

| Part | Takes | Gives |
| --- | --- | --- |
| `composer` | a song as text | remarks from the critic, or a page of notes with seconds, loudness and vibrato |
| `orchestra` | a page of notes, and mixing notes from a `.desk` | a WAV file |
| `ear` | a WAV file | words, scores and a picture |
| `eye` | a song, and its WAV file for the sound | a film |
| `command` | what you type | the four above as one program |

The composer, the orchestra and the ear meet only in those files. The composer does not know how a string moves, and the ear does not know what was written. Keep it that way: it is why the ear can be trusted to judge the rest.

In each part, `src/main.blood` reads the command line. A file such as `src/critic.blood` is the way in, and `src/critic/` holds its pieces. Tests are in `src/*_tests.blood`.

### Add an instrument

1. In `orchestra/src`, work out how it moves. Strings are in `strings.blood`, things you blow in `winds.blood`, things you strike in `metal.blood`. Name the paper or book the model follows.
2. In `orchestra/src/players.blood`, say how to ask it for a line, and how strong it is. In `hall/seating.blood`, give it chairs and a direction, and in `hall/voice.blood` the deepest note its body can send out.
3. In `composer/src/players.blood`, add it to `everybody` with its range, its weight and its job, so that the critic can judge it.
4. Test its pitch and loudness in `orchestra/src/orchestra_tests.blood`.
5. Add it to the list of players in `composer/README.md`, and to the models in `orchestra/README.md`.
6. Attach a scale and a short tune, soft and loud.

### Add a look

1. Write it as a file of your own, `NAME.metal`, and try it with `--look NAME.metal`. [Eye](eye/README.md) lists what a look can say and what it is told.
2. When it is done, put it in `eye/src/NAME.blood` and its word in `looks()` in `eye/src/look.blood`.
3. Add it to the tests that draw the same film twice and count its flashes. More than three a second is never allowed.
4. Compose it for all four shapes, and attach a sheet: `ichor eye sheet SONG.song OUT.png --at 5,60 --format all`.

### Add a composing rule

1. Add a line to `composer/craft/rules.txt`: what is measured, the threshold, why, the source, and which styles it fits.
2. Write the check in the file of `composer/src/critic/` that fits, under the same letter and number.
3. A remark says where, what a listener would feel, and what to do about it. If you cannot say what to do, it is a hint or it is nothing.
4. Test a phrase that breaks the rule and one that comes close and does not. The songs in `composer/songs` must still give the right answer.

### Add a listening check

1. Measure in the file of `ear/src` that fits; judge in `ear/src/judge/`. A fault says when, what was heard with its number, and what to try.
2. Add a made-up sound with a known answer to `ear/src/selftest.blood`, and one that must not set it off.
3. Say in `ear/README.md` what the number means and how far to trust it. "Low" is a fine answer.

## Style

The code follows [Blood's style guide](https://github.com/anomalyco/blood/blob/main/docs/blood-style.md). What we look for most:

- `pub` or `priv` on everything, and a `///` line on each `pub` item that says what it is for.
- Plain, whole words for names, and one name for one thing. An enum rather than a string for a state.
- Name the errors you catch.
- Lines under about 110 characters, and functions that fit on a screen.
- Comments that give the musical or physical reason. Those are the most valuable lines here; keep them.
- No `unsafe`, no dead code.

## Collect versions and hardware

Run this and paste the result in your report. **Take out your name and private paths first.**

### macOS

```sh
echo "ichor: $(git rev-parse --short HEAD)"
echo "blood: $(blood --version 2>&1 | head -n1)"
echo "os:    $(sw_vers -productName) $(sw_vers -productVersion) $(uname -m)"
echo "cpu:   $(sysctl -n machdep.cpu.brand_string)"
echo "ram:   $(( $(sysctl -n hw.memsize) / 1073741824 )) GiB"
```

### Linux

```sh
echo "ichor: $(git rev-parse --short HEAD)"
echo "blood: $(blood --version 2>&1 | head -n1)"
echo "clang: $(clang --version 2>&1 | head -n1)"
echo "os:    $(. /etc/os-release && echo "$PRETTY_NAME") $(uname -m)"
echo "cpu:   $(lscpu | awk -F: '/Model name/{gsub(/^ +/,"",$2); print $2; exit}')"
echo "ram:   $(free -h | awk '/^Mem:/{print $2}')"
```

## Issues and pull requests with `gh`

`gh` skips the forms on the website, so follow them by hand.

1. **Pick the form** in `.github/ISSUE_TEMPLATE/`:

   | Form | Labels | Title starts with |
   | --- | --- | --- |
   | `01-bug-report.yml` | `bug,needs-triage` | `[bug] ` |
   | `02-sounds-wrong.yml` | `sound,needs-triage` | `[sound] ` |
   | `03-feature-request.yml` | `enhancement,needs-triage` | `[feat] ` |
   | `04-performance.yml` | `performance,needs-triage` | `[perf] ` |
   | `05-docs.yml` | `documentation,needs-triage` | `[docs] ` |
   | `06-other.yml` | `needs-triage` | `[other] ` |

2. **Use each field's label as a `### <label>` heading**, in the same order. Write `N/A` and why if you cannot fill one in.
3. **Be honest about what you checked.** Say whether you ran it, tested it or only read it, and whether a person listened. Never make up output, numbers or listening. An agent that cannot hear says so.
4. **Pass the text with `--body-file`.** Shells change backticks and `$` in `--body`.

```sh
gh issue create --repo G9Pedro/ichor-audio \
  --title "[sound] Oboe clicks at the start of soft notes" \
  --label "sound,needs-triage" \
  --body-file issue.md

gh pr create --repo G9Pedro/ichor-audio \
  --base main \
  --title "fix(orchestra): start soft oboe notes without a click" \
  --body-file pr.md
```

## What a good pull request looks like

- It does one thing. For anything large, open an issue first so that we can agree on the shape.
- Its title is `type(scope): short summary`. Types: `feat`, `fix`, `sound`, `perf`, `docs`, `refactor`, `test`, `ci`, `chore`. Scopes: `composer`, `orchestra`, `ear`, `cli`, or none.
- Its text follows `.github/PULL_REQUEST_TEMPLATE.md` and starts with what is different for a person.
- It shows real output. If it changes the sound, it has audio from before and after, and somebody has listened. Attach audio; do not commit it.
- It lists only checks that were run, with their real results.
- Something a user would notice gets a line under `Unreleased` in `CHANGELOG.md`.

`main` changes only through pull requests. They are squash merged, the branch is deleted, and history stays a straight line.
