FROM python:3.12-slim@sha256:090ba77e2958f6af52a5341f788b50b032dd4ca28377d2893dcf1ecbdfdfe203

WORKDIR /app

# Install system dependencies
RUN apt-get update && apt-get install -y --no-install-recommends \
    ffmpeg \
    libsndfile1 \
    && rm -rf /var/lib/apt/lists/*

# Install MLX packages (Apple Silicon MLX for CPU-accelerated inference)
RUN pip install --no-cache-dir \
    mlx \
    mlx-lm \
    mlx-whisper

# Expose port
EXPOSE 8080

# Volume for model files
VOLUME ["/models"]

# Healthcheck
HEALTHCHECK --interval=30s --timeout=10s --start-period=5s --retries=3 \
    CMD python -c "import mlx_whisper" || exit 1

# Default command
CMD ["python", "-c", "print('openclaw-mlx ready')"]
