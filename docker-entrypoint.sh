#!/bin/bash
set -e

# Default user/group IDs
PUID=${PUID:-1000}
PGID=${PGID:-1000}

# Fix ownership of data directories (runs as root initially)
echo "Setting up permissions for UID:${PUID} GID:${PGID}..."
chown -R "${PUID}:${PGID}" /app/local /app/data 2>/dev/null || true

# Create preferences file if it doesn't exist (stored in mounted data directory)
PREFS_FILE="/app/data/preferences.json"
if [ ! -f "${PREFS_FILE}" ]; then
    echo '{}' > "${PREFS_FILE}"
    chown "${PUID}:${PGID}" "${PREFS_FILE}"
    echo "Created preferences file: ${PREFS_FILE}"
fi

# Verify PulseAudio connection to host (run as target user for proper socket access)
if [ -n "${PULSE_SERVER}" ]; then
    echo "Using host PulseAudio server: ${PULSE_SERVER}"
    sleep 1
    if command -v pactl &> /dev/null; then
        gosu "${PUID}:${PGID}" pactl info 2>/dev/null && echo "PulseAudio connection successful" || echo "Warning: Could not connect to PulseAudio server"
    fi
fi

# Build command arguments
ARGS=(
    --name "${DEVICE_NAME:-camper-desktop}"
    --wake-model "${WAKE_MODEL:-hey_mycroft}"
    --preferences-file "${PREFS_FILE}"
    --download-dir /app/local
)

# Add optional audio input device
if [ -n "${AUDIO_INPUT_DEVICE}" ]; then
    ARGS+=(--audio-input-device "${AUDIO_INPUT_DEVICE}")
fi

# Add optional audio output device
if [ -n "${AUDIO_OUTPUT_DEVICE}" ]; then
    ARGS+=(--audio-output-device "${AUDIO_OUTPUT_DEVICE}")
fi

# Add debug flag if enabled
if [ "${DEBUG}" = "true" ] || [ "${DEBUG}" = "1" ]; then
    ARGS+=(--debug)
fi

# Execute the application as the specified user
exec gosu "${PUID}:${PGID}" python3 -m linux_voice_assistant "${ARGS[@]}"
