#!/bin/sh
# Records app launch frequency and executes the command
# Usage: launch-track.sh "<App Name>" "<Command>"

NAME="$1"
CMD="$2"
DB="${XDG_CACHE_HOME:-$HOME/.cache}/fvwm-dynxdg-usage"

mkdir -p "$(dirname "$DB")"
touch "$DB"

if [ -n "$NAME" ] && [ -n "$CMD" ]; then
    awk -F'\t' -v name="$NAME" -v cmd="$CMD" '
    BEGIN { found = 0 }
    $2 == name {
        $1 = $1 + 1
        $3 = cmd
        found = 1
    }
    $0 != "" { print $1 "\t" $2 "\t" $3 }
    END {
        if (!found) print "1\t" name "\t" cmd
    }
    ' "$DB" > "$DB.tmp" && mv "$DB.tmp" "$DB"
fi

# Launch the application detached
nohup sh -c "$CMD" >/dev/null 2>&1 &
