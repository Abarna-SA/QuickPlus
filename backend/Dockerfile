# ═══════════════════════════════════════
# Quick+ PhishGuard — Production Dockerfile
# Multi-stage build: builder → runner
# ═══════════════════════════════════════

FROM python:3.11-slim AS builder

WORKDIR /app

# Install system dependencies for building
RUN apt-get update && apt-get install -y --no-install-recommends \
    gcc libpq-dev \
    && rm -rf /var/lib/apt/lists/*

# Create a virtual environment
RUN python -m venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"

# Install Python dependencies
COPY requirements.txt ./
RUN pip install --no-cache-dir -r requirements.txt

# Set PRISMA_HOME_DIR to ensure the generated client hardcodes the right engine path for production
ENV PRISMA_HOME_DIR=/app

# Copy schema and generate Prisma client in the builder stage
COPY infrastructure/database/schema.prisma ./infrastructure/database/schema.prisma
RUN prisma generate --schema=infrastructure/database/schema.prisma


# ── Production stage ──
FROM python:3.11-slim AS runner

WORKDIR /app

# Install runtime dependencies only
RUN apt-get update && apt-get install -y --no-install-recommends \
    libpq5 curl openssl libatomic1 \
    && rm -rf /var/lib/apt/lists/*

# Copy virtual environment with installed packages and generated Prisma client
COPY --from=builder /opt/venv /opt/venv
ENV PATH="/opt/venv/bin:$PATH"
ENV PRISMA_HOME_DIR=/app

# Create non-root user
RUN groupadd -r appuser && useradd -r -g appuser -d /app -s /sbin/nologin appuser

# Copy application code
COPY . .

# Copy Prisma engine binaries (required for runtime)
COPY --from=builder /app/.cache/prisma-python /app/.cache/prisma-python

# Own app directory
RUN chown -R appuser:appuser /app

# Switch to non-root user
USER appuser


# Expose port
EXPOSE 8000

# Production startup:
#   1. prisma db push — applies schema (idempotent, safe to run every deploy)
#   2. uvicorn — always starts even if db push fails (graceful degradation)
CMD ["/bin/sh", "-c", "prisma db push --schema=infrastructure/database/schema.prisma --skip-generate; uvicorn main:app --host 0.0.0.0 --port ${PORT:-8000} --proxy-headers --forwarded-allow-ips='*'"]
