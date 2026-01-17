FROM python:3.13-slim

# Install system dependencies
RUN apt-get update && apt-get install -y \
    libportaudio2 \
    libmpv-dev \
    build-essential \
    gcc \
    g++ \
    make \
    pulseaudio-utils \
    libpulse0 \
    git \
    gosu \
    iproute2 \
    && rm -rf /var/lib/apt/lists/*

# Set working directory
WORKDIR /app

# Clone the latest version from GitHub
RUN git clone https://github.com/OHF-Voice/linux-voice-assistant.git . && \
    git checkout main

# Install Python dependencies
RUN pip install --no-cache-dir --upgrade pip setuptools wheel && \
    pip install --no-cache-dir -e .

# Create directories for preferences and downloads
RUN mkdir -p /app/local /app/data

# Copy custom entrypoint script (with PulseAudio support)
# This overrides any entrypoint that might exist in the repo
COPY docker-entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# Run the application
ENTRYPOINT ["/entrypoint.sh"]
