#!/usr/bin/env bash
# Checks that Brume and Brume Ardoise stay in step, then compiles both themes.
#
# Brume Ardoise shares every rule with Brume: its partials and lib/main.js are copies,
# and its ui-variables.less is Brume's file followed by an "Ardoise" block of color
# tokens. Mailspring themes are separate packages and cannot import each other, so the
# copies are kept in step by this script.
#
# Usage, from the repository root:
#   scripts/check.sh            check only
#   scripts/check.sh --sync     copy Brume's partials and lib/main.js into Brume Ardoise,
#                               then check
#
# Compiling needs a checkout of Mailspring's sources at the targeted version (the themes
# import its base variables and mixins), and Node.js for less 3, Mailspring's compiler:
#   git clone --depth 1 --branch 2.0.2 https://github.com/Foundry376/Mailspring.git
#   MAILSPRING_SRC=path/to/Mailspring scripts/check.sh
# Without MAILSPRING_SRC, the compile step is skipped. LESSC overrides the compiler
# command (default: npx -y -p less@3 lessc).

set -euo pipefail
cd "$(dirname "$0")/.."

A=brume
B=brume-ardoise
fail=0
ok() { printf '  ok    %s\n' "$1"; }
ko() { printf '  FAIL  %s\n' "$1"; fail=1; }

if [[ ${1:-} == --sync ]]; then
  rm -rf "$B/styles/partials"
  cp -R "$A/styles/partials" "$B/styles/partials"
  cp "$A/lib/main.js" "$B/lib/main.js"
  echo "Synced partials and lib/main.js from $A to $B."
fi

echo "Consistency"
if diff -r "$A/styles/partials" "$B/styles/partials" >/dev/null; then
  ok "partials identical"
else
  ko "partials differ (run scripts/check.sh --sync after editing Brume's)"
  diff -rq "$A/styles/partials" "$B/styles/partials" || true
fi

if cmp -s "$A/lib/main.js" "$B/lib/main.js"; then
  ok "lib/main.js identical"
else
  ko "lib/main.js differs"
fi

# Shared part of ui-variables.less: everything before the Ardoise marker, trailing blank
# lines ignored.
trim() { awk '{ l[NR] = $0 } END { n = NR; while (n > 0 && l[n] == "") n--; for (i = 1; i <= n; i++) print l[i] }'; }
marker='^//=* Ardoise =*//$'
if ! grep -q "$marker" "$B/styles/ui-variables.less"; then
  ko "Ardoise marker missing in $B/styles/ui-variables.less"
elif diff <(trim < "$A/styles/ui-variables.less") \
          <(awk -v m="$marker" '$0 ~ m { exit } { print }' "$B/styles/ui-variables.less" | trim) >/dev/null; then
  ok "ui-variables.less: shared part identical"
else
  ko "ui-variables.less: shared part differs (theme-specific values go in the Ardoise block)"
fi

va=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$A/package.json")
vb=$(sed -n 's/.*"version": *"\([^"]*\)".*/\1/p' "$B/package.json")
if [[ -n $va && $va == "$vb" ]]; then
  ok "package.json versions: $va"
else
  ko "package.json versions differ: $A $va, $B $vb"
fi

if git ls-files | grep -qi '\.ds_store$'; then
  ko ".DS_Store tracked"
else
  ok "no .DS_Store tracked"
fi

echo "Compile"
if [[ -z ${MAILSPRING_SRC:-} ]]; then
  echo "  skip  MAILSPRING_SRC not set"
else
  LESSC=${LESSC:-npx -y -p less@3 lessc}
  base="$MAILSPRING_SRC/app/static/style"
  [[ -d $base ]] || { ko "no app/static/style in $MAILSPRING_SRC"; exit 1; }
  for t in "$A" "$B"; do
    out=$(mktemp)
    if $LESSC --include-path="$t/styles:$base:$base/base" "$t/styles/index.less" "$out" 2>/tmp/brume-check-$$.log; then
      ok "$t compiles ($(wc -c < "$out" | tr -d ' ') bytes of CSS)"
    else
      ko "$t does not compile"
      cat /tmp/brume-check-$$.log
    fi
    rm -f "$out" /tmp/brume-check-$$.log
  done
fi

if (( fail )); then
  echo "Some checks failed."
  exit 1
fi
echo "All checks passed."
