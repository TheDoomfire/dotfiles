#!/usr/bin/env bash
set -euo pipefail
export LC_ALL=C.UTF-8

year="${1:-$(date +%Y)}"
url="https://sverigesradio.se/artikel/vanliga-fragor-och-svar-om-musikhjalpen"

declare -A month=(
  [januari]=01 [februari]=02 [mars]=03 [april]=04 [maj]=05 [juni]=06
  [juli]=07 [augusti]=08 [september]=09 [oktober]=10 [november]=11 [december]=12
)

text=$(curl -fsSL "$url" \
  | sed -e 's/<[^>]*>/ /g' \
        -e 's/&nbsp;/ /g' -e 's/&ndash;/-/g' -e 's/&#8211;/-/g' -e 's/–/-/g' \
  | tr -s '[:space:]' ' ')

# "Musikhjälpen 2026" followed within ~40 chars by "30 november-6 december"
sentence=$(grep -oPi "Musikhjälpen $year.{0,40}?\K[0-9]{1,2} ?[a-zåäö]* ?- ?[0-9]{1,2} [a-zåäö]+" <<< "$text" | head -n1) || true
[[ -n "$sentence" ]] || { echo "Could not find dates for $year" >&2; exit 1; }

re='([0-9]{1,2}) ?([a-zåäö]+)? ?- ?([0-9]{1,2}) ([a-zåäö]+)'
[[ "${sentence,,}" =~ $re ]] || { echo "Could not parse: $sentence" >&2; exit 1; }

d1="${BASH_REMATCH[1]}"; m1="${BASH_REMATCH[2]:-${BASH_REMATCH[4]}}"
d2="${BASH_REMATCH[3]}"; m2="${BASH_REMATCH[4]}"

[[ -n "${month[$m1]:-}" && -n "${month[$m2]:-}" ]] || { echo "Unknown month in: $sentence" >&2; exit 1; }

printf "%s-%s-%02d %s-%s-%02d\n" "$year" "${month[$m1]}" "$((10#$d1))" "$year" "${month[$m2]}" "$((10#$d2))"
