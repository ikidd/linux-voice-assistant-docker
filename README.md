# Linux Voice Assistant Docker

Docker setup for the [Linux Voice Assistant](https://github.com/OHF-Voice/linux-voice-assistant).

## Quick Start

1. Edit `docker-compose.yml` to set your `DEVICE_NAME` and `WAKE_MODEL`:
   ```yaml
   DEVICE_NAME=your-device-name
   WAKE_MODEL=hey_mycroft
   ```

2. Build and run:
   ```bash
   docker compose up -d
   ```

3. View logs:
   ```bash
   docker compose logs -f
   ```

## Configuration

Edit environment variables in `docker-compose.yml`:
- `DEVICE_NAME`: Your device name in Home Assistant
- `WAKE_MODEL`: Wake word model (e.g., `hey_mycroft`, `hey_jarvis`, `okay_computer`)
- `AUDIO_INPUT_DEVICE`: Optional audio input device
- `AUDIO_OUTPUT_DEVICE`: Optional audio output device
- `DEBUG`: Set to `true` to enable debug logging
- `PUID`/`PGID`: User/group IDs (default: 1000)

### Available Wake Words

Built-in models:
- `alexa`, `choo_choo_homie`, `hey_home_assistant`, `hey_jarvis`, `hey_luna`, `hey_mycroft`, `okay_computer`, `okay_nabu`

OpenWakeWord models (use with `openWakeWord/` prefix):
- `alexa_v0.1`, `hey_jarvis_v0.1`, `hey_mycroft_v0.1`, `hey_rhasspy_v0.1`, `ok_nabu_v0.1`

## Audio Setup

The container uses the host's PulseAudio/PipeWire server via the XDG_RUNTIME_DIR socket.

### Requirements

- PulseAudio or PipeWire running on the host
- User ID 1000 (or adjust `PUID`/`PGID` in docker-compose.yml)

### SELinux (Fedora/RHEL/CentOS)

On systems with SELinux enabled, the container uses `security_opt: label:disable` to access the host's audio socket. This is required because the XDG_RUNTIME_DIR contains special mount points that cannot be relabeled.

### Verifying Audio

Test that PulseAudio is accessible:
```bash
pactl info
```

## Home Assistant Integration

This voice assistant connects to Home Assistant using the [ESPHome integration](https://www.home-assistant.io/integrations/esphome/).

### Prerequisites

1. **Home Assistant** with the **Assist** pipeline configured
2. A **speech-to-text** provider (e.g., Whisper, Faster Whisper)
3. A **text-to-speech** provider (e.g., Piper)
4. Optionally, a **conversation agent** (e.g., OpenAI, local LLM)

### Setup Steps

1. **Start the Voice Assistant Container**:
   ```bash
   docker compose up -d
   ```
   The container uses host networking and will automatically be discovered by Home Assistant via mDNS.

2. **Add the Device in Home Assistant**:
   - Go to **Settings** → **Devices & Services**
   - The voice assistant should appear as a discovered ESPHome device
   - Click **Configure** to add it

3. **Assign to an Assist Pipeline**:
   - Go to **Settings** → **Voice Assistants**
   - Create or edit a pipeline
   - The voice assistant will use this pipeline for voice commands

### Verifying Connection

Check the container logs to confirm connection:
```bash
docker compose logs -f
```

You should see:
```
INFO:__main__:Server started (host=0.0.0.0, port=6053)
INFO:linux_voice_assistant.satellite:Connected to Home Assistant
```

### Troubleshooting

- **Device not discovered**: Ensure `network_mode: host` is set in docker-compose.yml
- **Connection issues**: Check that port 6053 is not blocked by a firewall
- **Wake word not responding**: Verify the `WAKE_MODEL` is correctly set and audio input is working

## Stopping

```bash
docker compose down
```

To remove volumes (reset all data):
```bash
docker compose down -v
```
