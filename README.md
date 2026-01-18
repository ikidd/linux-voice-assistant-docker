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

## GitHub Actions

This repository includes a GitHub Actions workflow that automatically builds and pushes Docker images when the upstream repository (`OHF-Voice/linux-voice-assistant`) has changes.

### Setup

1. **Configure Git Credentials Secret**:
   - Go to your repository's Settings → Secrets and variables → Actions
   - Click "New repository secret"
   - Name: `GIT_CREDENTIALS`
   - Value: Your Git credentials in the format:
     ```
     https://username:token@github.com
     ```
     For a GitHub Personal Access Token (PAT), use:
     ```
     https://YOUR_USERNAME:YOUR_PAT@github.com
     ```
   - Click "Add secret"

2. **Workflow Behavior**:
   - The workflow runs daily at 2 AM UTC (configurable in `.github/workflows/docker-build.yml`)
   - It checks the upstream repository for new commits
   - If changes are detected, it builds and pushes the Docker image to GitHub Container Registry (ghcr.io)
   - Images are tagged with:
     - `latest` (for the default branch)
     - `upstream-<SHA>` (with the upstream commit SHA)
     - Branch name and commit SHA tags

3. **Manual Trigger**:
   - You can manually trigger the workflow from the Actions tab → "Build Docker Image" → "Run workflow"

### Using the Built Image

After the workflow runs, you can pull the image from GitHub Container Registry:

```bash
docker pull ghcr.io/YOUR_USERNAME/linux-voice-assistant-docker:latest
```

Replace `YOUR_USERNAME` with your GitHub username or organization name.
