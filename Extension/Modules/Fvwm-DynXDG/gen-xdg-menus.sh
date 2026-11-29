#!/bin/sh
# Fast single-pass XDG .desktop parser for Fvwm3 (with usage tracking)
# Usage: gen-xdg-menus.sh <IncludeRegex> [ExcludeRegex]

INC="$1"
EXC="$2"
WRAPPER="$HOME/.fvwm/Extension/Modules/Fvwm-DynXDG/launch-track.sh"

awk -v inc="$INC" -v exc="$EXC" -v wrap="$WRAPPER" '
BEGIN {
    inc_l = tolower(inc)
    exc_l = tolower(exc)
}
FNR == 1 {
    if (NR > 1) emit()
    name = ""; cmd = ""; match_inc = 0; skip = 0
}
/^NoDisplay=true/ { skip = 1 }
/^Name=/ && name == "" {
    name = substr($0, 6)
}
/^Exec=/ && cmd == "" {
    cmd = substr($0, 6)
    gsub(/ %[a-zA-Z]/, "", cmd)
}
/^(Categories|Name|GenericName|Exec)=/ {
    val = tolower(substr($0, index($0, "=") + 1))
    if (val ~ ("(^|[^a-z0-9_])(" inc_l ")([^a-z0-9_]|$)")) {
        match_inc = 1
    }
}
END {
    if (NR > 0) emit()
}
function emit() {
    if (!skip && match_inc && name != "" && cmd != "") {
        if (exc_l != "" && tolower(name) ~ exc_l) return
        gsub(/"/, "\\\"", name)
        gsub(/"/, "\\\"", cmd)
        printf "+ \"%s\" Exec exec \"%s\" \"%s\" \"%s\"\n", name, wrap, name, cmd
    }
}
' /usr/share/applications/*.desktop \
  /usr/local/share/applications/*.desktop \
  "$HOME/.local/share/applications/"*.desktop \
  /var/lib/flatpak/exports/share/applications/*.desktop \
  "$HOME/.local/share/flatpak/exports/share/applications/"*.desktop \
  2>/dev/null | sort -u
