#!/bin/sh

# Copy userEXTSAMPLE.conf to ~/.fvwm/user.conf if it does not exist

cd "$HOME/.fvwm" || exit 1

FILE="user.conf"
if [ ! -f "$FILE" ]; then
    cp "$HOME/.fvwm/Setup/userEXTSAMPLE.conf" "$FILE"
fi
