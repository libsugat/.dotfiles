#!/bin/bash

# Get the absolute path to the directory this script is in
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Navigate to the correct target directory (../systemd)
SYSTEMD_DIR="$SCRIPT_DIR/../systemd"

# Wait up to 5 seconds for wl-gammarelay-rs to register on D-Bus
for _ in {1..50}; do
    if busctl --user list | grep -q "rs.wl-gammarelay"; then
        break
    fi
    sleep 0.1
done

# Get current time in minutes since midnight
current_minutes=$((10#$(date +%H) * 60 + 10#$(date +%M)))
start_time=$((5 * 60 + 30))   # 330 (05:30)
end_time=$((19 * 60 + 30))    # 1170 (19:30) 7:30pm

if [ "$current_minutes" -ge "$start_time" ] && [ "$current_minutes" -lt "$end_time" ]; then
    "$SYSTEMD_DIR/set_temp_low.sh" &
else
    "$SYSTEMD_DIR/set_temp_high.sh" &
fi

