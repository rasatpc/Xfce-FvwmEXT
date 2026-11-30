#!/bin/sh

# Copy userEXTSAMPLE.sys to ~/.fvwm/userEXT.sys if it does not exist

cd "$HOME/.fvwm" || exit 1

FILE="userEXT.sys"
if [ ! -f "$FILE" ]; then
    cp "$HOME/.fvwm/Setup/userEXTSAMPLE.sys" "$FILE"
fi
