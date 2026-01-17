# Docker Setup for Linux Voice Assistant

This directory contains Docker configuration files to run the Linux Voice Assistant in a containerized environment.

## Prerequisites

1. Docker and Docker Compose installed
2. Audio system configured (ALSA or PulseAudio)
3. User permissions to access audio devices

## Quick Start

1. Copy the environment variables file (optional):
   ```bash
   cp .env.example .env
   ```

2. Edit `.env` file with your settings:
   ```bash
   DEVICE_NAME=camper-desktop
   WAKE_MODEL=hey_mycroft
   UID=$(id -u)
   GID=$(id -g)
   ```

3. Build and run:
   ```bash
   docker-compose up -d
   ```

4. View logs:
   ```bash
   docker-compose logs -f
   ```

## Environment Variables

- `DEVICE_NAME`: Name of the device in Home Assistant (required)
- `WAKE_MODEL`: Wake word model to use (default: `hey_mycroft`)
- `AUDIO_INPUT_DEVICE`: Optional audio input device name
- `AUDIO_OUTPUT_DEVICE`: Optional audio output device name
- `DEBUG`: Set to `true` or `1` to enable debug logging
- `UID`: User ID for audio device access (default: 1000)
- `GID`: Group ID for audio device access (default: 1000)

## Audio Configuration

The container is configured to access audio devices through:

1. **ALSA**: Direct access via `/dev/snd` devices
2. **PulseAudio**: Socket mounted from host (if available)

The container runs with `network_mode: host` to ensure proper network discovery and audio access.

## Finding Audio Devices

To list available audio devices, you can run:

```bash
# List input devices
docker-compose run --rm voice-assistant --list-input-devices

# List output devices
docker-compose run --rm voice-assistant --list-output-devices
```

Then set `AUDIO_INPUT_DEVICE` and `AUDIO_OUTPUT_DEVICE` in your `.env` file accordingly.

## Troubleshooting

### Audio not working

1. Ensure your user is in the `audio` group:
   ```bash
   sudo usermod -aG audio $USER
   ```
   (Log out and back in for changes to take effect)

2. Check audio device permissions:
   ```bash
   ls -l /dev/snd/
   ```

3. For PulseAudio, ensure the socket exists:
   ```bash
   ls -la /run/user/$(id -u)/pulse/
   ```

### Container can't access microphone/speaker

- Verify the user ID and group ID in `.env` match your system user
- Check that `/dev/snd` devices are accessible
- Try running with `privileged: true` in docker-compose.yml (not recommended for production)

## Stopping the Container

```bash
docker-compose down
```

## Rebuilding

After making changes to the code or Dockerfile:

```bash
docker-compose build
docker-compose up -d
```
