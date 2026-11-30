#!/bin/sh

# Temporarily close Conky while FVWM is running

echo "Monitoring started. Watching for Conky..."

while true; do
    # Check if Conky is running for the current user
    if pgrep -u "$(id -u)" -x "conky" > /dev/null 2>&1; then
        # Gracefully terminate first (SIGTERM) so Conky cleans up its X11 window properly
        pkill -u "$(id -u)" -x "conky" 2>/dev/null
        echo "[$(date +%T)] Conky detected and closed."
    fi
    # Sleep for 1 second (POSIX-compliant)
    sleep 1
done
