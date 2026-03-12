#!/bin/bash
# Play 5 seconds of silence to keep Bluetooth speakers awake.
# Silent on success, logs errors to stderr. Exits 0 if no sink available.

set -euo pipefail

# Find the default sink; exit cleanly if none available
DEFAULT_SINK=$(pactl get-default-sink 2>/dev/null) || {
    echo "keep-speakers-active: no PulseAudio/PipeWire sink available, skipping" >&2
    exit 0
}

if [[ -z "$DEFAULT_SINK" ]]; then
    echo "keep-speakers-active: no default sink configured, skipping" >&2
    exit 0
fi

# Set volume to 100%
pactl set-sink-volume "$DEFAULT_SINK" 100% 2>/dev/null || true

# Generate and play 5 seconds of silence via ffmpeg -> paplay
ffmpeg -loglevel quiet -f lavfi -i anullsrc=r=44100:cl=stereo -t 5 -f wav - \
    | paplay --raw --format=s16le --rate=44100 --channels=2 2>/dev/null
