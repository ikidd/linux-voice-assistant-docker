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
   docker-compose up -d
   ```

3. View logs:
   ```bash
   docker-compose logs -f
   ```

## Configuration

Edit environment variables in `docker-compose.yml`:
- `DEVICE_NAME`: Your device name in Home Assistant
- `WAKE_MODEL`: Wake word model (e.g., `hey_mycroft`, `hey_jarvis`, `okay_computer`)
- `AUDIO_INPUT_DEVICE`: Optional audio input device
- `AUDIO_OUTPUT_DEVICE`: Optional audio output device
- `DEBUG`: Set to `true` to enable debug logging
- `PUID`/`PGID`: User/group IDs (default: 1000)

## Audio Setup

The container uses the host's PulseAudio server. Make sure your user is in the `audio` group:
```bash
sudo usermod -aG audio $USER
```

## Stopping

```bash
docker-compose down
```
