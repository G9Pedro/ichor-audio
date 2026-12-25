#!/bin/sh
# Rules every tracked file has to keep. Run it anywhere in the repository:
#
#   sh .github/scripts/hygiene.sh
#
# It is a shell script so that it runs in seconds, before Blood is installed.
set -u
LC_ALL=C
export LC_ALL
cd "$(git rev-parse --show-toplevel)" || exit 2
failed=0

# rule NAME WHAT-IS-WRONG FINDINGS: counts the findings, one a line, and prints each as an error.
rule() {
  count=0
  [ -z "$3" ] || count=$(printf '%s\n' "$3" | wc -l | tr -d ' ')
  printf '%-14s %s\n' "$1" "$count"
  [ "$count" -eq 0 ] && return
  failed=1
  printf '%s\n' "$3" | cut -c1-200 | while IFS= read -r line; do printf '::error::%s: %s\n' "$2" "$line"; done
}

# Blood source with strings and comments blanked out, as FILE:LINE: TEXT, where the text matches $1.
blood_code() {
  git grep -lz -e '' -- '*.blood' | xargs -0 awk -v want="$1" '{
    code = $0
    gsub(/"([^"\\]|\\.)*"/, "\"\"", code)
    sub(/\/\/.*/, "", code)
    if (code ~ want) print FILENAME ":" FNR ": " $0
  }' /dev/null
}

# The dash and the names are put together here so that this file keeps its own rules.
dash=$(printf '\342\200\224')
models='cl''aude|anth''ropic|open''ai|chat''gpt|gp''t-[0-9]|gem''ini-[0-9]|lla''ma-?[0-9]'
sounds='wav|aiff?|flac|mp3|ogg|opus|m4a|aac|mid|sf2|sfz'
builds='zip|gz|tgz|tar|7z|rar|exe|dll|so|dylib|a|o|obj|lib|class|jar|pdb|log'

rule em_dash 'em dash' "$(git grep -nI -F -e "$dash")"
rule user_path 'path from somebody'\''s computer' \
  "$(git grep -nIE '(/Users|/home)/[A-Za-z0-9._-]+|[A-Za-z]:[\\/]+Users[\\/]')"
rule model_name 'name of an AI model or its maker' "$(git grep -nIiE "$models")"
rule sound_file 'audio does not belong in the repository' "$(git ls-files | grep -iE "\.($sounds)$")"
rule build_file 'archive or build output' "$(git ls-files | grep -iE "\.($builds)$")"
rule binary 'binary file' "$(git ls-files --eol | grep '^i/-text' | cut -f2)"
rule line_ends 'needs LF line ends' \
  "$(git ls-files --eol '*.yml' '*.yaml' '*.sh' '*.blood' | grep -E '^i/(crlf|mixed)' | cut -f2)"
rule let_mut 'write let; every let can change' "$(blood_code '(^|[^A-Za-z0-9_])let[ \t]+mut([^A-Za-z0-9_]|$)')"
rule block_comment 'write // instead' "$(blood_code '/[*]')"

exit "$failed"
