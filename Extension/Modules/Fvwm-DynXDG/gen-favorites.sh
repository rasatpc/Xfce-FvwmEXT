#!/bin/sh
# Outputs the top 12 most-used applications as Fvwm3 menu items

DB="${XDG_CACHE_HOME:-$HOME/.cache}/fvwm-dynxdg-usage"
WRAPPER="$HOME/.fvwm/Extension/Modules/Fvwm-DynXDG/launch-track.sh"
LIMIT=12

if [ ! -s "$DB" ]; then
    printf '+ "(No usage history yet)" Nop\n'
    exit 0
fi

sort -t "$(printf '\t')" -k1,1nr -k2,2 "$DB" | head -n "$LIMIT" | awk -F'\t' -v wrap="$WRAPPER" '
{
    name = $2
    cmd = $3
    gsub(/"/, "\\\"", name)
    gsub(/"/, "\\\"", cmd)
    printf "+ \"%s\" Exec exec \"%s\" \"%s\" \"%s\"\n", name, wrap, name, cmd
}
'

printf '+ " " Nop\n'
printf '+ "" Nop\n'
printf '+ "✖  Clear Favorites" Exec exec rm -f "%s"\n' "$DB"
