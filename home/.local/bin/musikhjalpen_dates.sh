#!/usr/bin/env bash
# musikhjalpen_dates.sh - prints start and end date as YYYY-MM-DD
set -euo pipefail

year="${1:-$(date +%Y)}"
url="https://sverigesradio.se/artikel/vanliga-fragor-och-svar-om-musikhjalpen"

declare -A month=(
  [januari]=01 [februari]=02 [mars]=03 [april]=04 [maj]=05 [juni]=06
  [juli]=07 [augusti]=08 [september]=09 [oktober]=10 [november]=11 [december]=12
)

# Strip HTML tags and collapse whitespace
text=$(curl -fsSL "$url" | sed 's/<[^>]*>/ /g' | tr -s '[:space:]' ' ')

# Grab the sentence "Musikhjälpen 2026 är 30 november-6 december"
sentence=$(grep -oP "Musikhjälpen $year är \K[^.]*" <<< "$text" | head -n1) || true
[[ -n "$sentence" ]] || { echo "Could not find dates for $year" >&2; exit 1; }

# Matches "30 november-6 december" and also "14-20 december"
re='([0-9]{1,2}) ?([a-zåäö]+)? ?[-–] ?([0-9]{1,2}) ([a-zåäö]+)'
[[ "${sentence,,}" =~ $re ]] || { echo "Could not parse: $sentence" >&2; exit 1; }

d1="${BASH_REMATCH[1]}"
m1="${BASH_REMATCH[2]:-${BASH_REMATCH[4]}}"   # start month defaults to end month
d2="${BASH_REMATCH[3]}"
m2="${BASH_REMATCH[4]}"

printf -v start "%s-%s-%02d" "$year" "${month[$m1]}" "$((10#$d1))"
printf -v end   "%s-%s-%02d" "$year" "${month[$m2]}" "$((10#$d2))"

echo "$start $end"
