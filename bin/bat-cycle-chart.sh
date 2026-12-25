#!/usr/bin/env sh
set -eu
cycles="${BAT_CYCLES:?missing BAT_CYCLES}"
limit="${BAT_LIMIT:-1000}"
[ "$cycles" -ge 0 ] && [ "$limit" -gt 0 ] || exit 2
filled=$(( cycles * 20 / limit ))
[ "$filled" -gt 20 ] && filled=20
bar=$(awk -v n="$filled" 'BEGIN{for(i=0;i<n;i++)printf "#";for(i=n;i<20;i++)printf "."}')
printf "cycles [%s] %d/%d\n" "$bar" "$cycles" "$limit"