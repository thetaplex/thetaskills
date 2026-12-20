#!/usr/bin/env bash
# docket.py ics writes UTC times: system local, --tz, and all-day dates. Runs in a temp project folder.
set -euo pipefail
REPO="$(cd "$(dirname "$0")/.." && pwd -P)"
DOCKET="$REPO/skills/manage-docket/scripts/docket.py"
T=$(mktemp -d); trap 'rm -rf "$T"' EXIT; cd "$T"
die() { echo "FAIL $*"; exit 1; }

# System zone Asia/Kolkata (UTC+5:30): 19:00 local is 13:30 UTC
TZ=Asia/Kolkata python3 "$DOCKET" ics --title T --start 2026-12-22T19:00 --end 2026-12-22T20:00 >/dev/null
grep -q "DTSTART:20261222T133000Z" docket/calendar/t.ics || die "system local start: $(cat docket/calendar/t.ics)"
grep -q "DTEND:20261222T143000Z" docket/calendar/t.ics || die "system local end"

# --tz: 08:30 New York (UTC-5 in December) is 13:30 UTC, whatever the system zone
TZ=Asia/Kolkata python3 "$DOCKET" ics --title T --start 2026-12-22T08:30 --tz America/New_York >/dev/null
grep -q "DTSTART:20261222T133000Z" docket/calendar/t.ics || die "--tz start"

# Unknown zone fails with a clear message
out=$(python3 "$DOCKET" ics --title T --start 2026-12-22T08:30 --tz Mars/Olympus 2>&1) && die "unknown zone passed"
grep -q "unknown time zone 'Mars/Olympus'" <<<"$out" || die "unknown zone message: $out"

# All-day dates are not converted
python3 "$DOCKET" ics --title T --start 2026-12-22 >/dev/null
grep -q "DTSTART;VALUE=DATE:20261222" docket/calendar/t.ics || die "all-day start"

echo "manage-docket ics ok"
