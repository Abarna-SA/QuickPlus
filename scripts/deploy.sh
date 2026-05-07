#!/bin/bash
# ═══════════════════════════════════════
# Quick+ PhishGuard — Production Deployment Script
# ═══════════════════════════════════════
#
# Usage:
#   chmod +x scripts/deploy.sh
#   ./scripts/deploy.sh [command]
#
# Commands:
#   setup    — First-time setup (directories, secrets, JWT keys)
#   start    — Start all services
#   stop     — Stop all services
#   restart  — Restart API + workers (zero-downtime)
#   migrate  — Run database migrations
#   seed     — Seed the database
#   logs     — Tail logs
#   status   — Show service status
#   backup   — Backup database

set -e

COMPOSE_FILE="docker-compose.prod.yml"
PROJECT="quickplus"

# ── Colors ──
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

log() { echo -e "${GREEN}[DEPLOY]${NC} $1"; }
warn() { echo -e "${YELLOW}[WARN]${NC} $1"; }
error() { echo -e "${RED}[ERROR]${NC} $1"; exit 1; }

# ── Pre-flight Check ──
preflight() {
    command -v docker >/dev/null 2>&1 || error "Docker not installed"
    command -v docker compose >/dev/null 2>&1 || error "Docker Compose not installed"
    [ -f "$COMPOSE_FILE" ] || error "$COMPOSE_FILE not found"
    log "Pre-flight checks passed ✅"
}

# ── Setup ──
cmd_setup() {
    log "Setting up production environment..."

    # Create directories
    mkdir -p secrets nginx/ssl storage/models

    # Generate JWT keys if not present
    if [ ! -f "secrets/jwt_private.pem" ]; then
        openssl genrsa -out secrets/jwt_private.pem 2048
        openssl rsa -in secrets/jwt_private.pem -pubout -out secrets/jwt_public.pem
        log "JWT keys generated"
    else
        log "JWT keys already exist (skipping)"
    fi

    # Create secret files if not present
    for secret in database_url sendgrid_api_key db_user db_password; do
        if [ ! -f "secrets/${secret}.txt" ]; then
            echo "CHANGE_ME" > "secrets/${secret}.txt"
            warn "Created secrets/${secret}.txt — UPDATE WITH REAL VALUES"
        fi
    done

    # Generate SSL certs if not present
    if [ ! -f "nginx/ssl/fullchain.pem" ]; then
        ./scripts/generate_ssl.sh localhost
    fi

    log "Setup complete ✅"
    warn "Remember to update secrets/*.txt with production values!"
}

# ── Start ──
cmd_start() {
    preflight
    log "Starting all services..."
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" up -d
    log "Services started ✅"
    cmd_status
}

# ── Stop ──
cmd_stop() {
    log "Stopping all services..."
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" down
    log "Services stopped ✅"
}

# ── Restart (zero-downtime) ──
cmd_restart() {
    preflight
    log "Rolling restart (zero-downtime)..."
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" up -d --no-deps --build api
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" up -d --no-deps --build worker
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" up -d --no-deps --build beat
    log "Restart complete ✅"
}

# ── Migrate ──
cmd_migrate() {
    log "Running database migrations..."
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" exec api prisma db push --accept-data-loss
    log "Migrations applied ✅"
}

# ── Seed ──
cmd_seed() {
    log "Seeding database..."
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" exec api python -m prisma.seed
    log "Seed complete ✅"
}

# ── Logs ──
cmd_logs() {
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" logs -f --tail=100 "${1:-}"
}

# ── Status ──
cmd_status() {
    echo ""
    echo "╔══════════════════════════════════════╗"
    echo "║     Quick+ Service Status            ║"
    echo "╚══════════════════════════════════════╝"
    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" ps
    echo ""
}

# ── Backup ──
cmd_backup() {
    BACKUP_DIR="backups"
    TIMESTAMP=$(date +%Y%m%d_%H%M%S)
    BACKUP_FILE="${BACKUP_DIR}/quickplus_${TIMESTAMP}.sql.gz"

    mkdir -p "$BACKUP_DIR"
    log "Backing up database to ${BACKUP_FILE}..."

    docker compose -f "$COMPOSE_FILE" -p "$PROJECT" exec -T db \
        pg_dump -U "$(cat secrets/db_user.txt)" quickplus | gzip > "$BACKUP_FILE"

    log "Backup complete: ${BACKUP_FILE} ($(du -h "$BACKUP_FILE" | cut -f1))"
}

# ── Main ──
case "${1:-help}" in
    setup)   cmd_setup ;;
    start)   cmd_start ;;
    stop)    cmd_stop ;;
    restart) cmd_restart ;;
    migrate) cmd_migrate ;;
    seed)    cmd_seed ;;
    logs)    cmd_logs "$2" ;;
    status)  cmd_status ;;
    backup)  cmd_backup ;;
    *)
        echo "Quick+ Deployment Script"
        echo ""
        echo "Usage: $0 {setup|start|stop|restart|migrate|seed|logs|status|backup}"
        echo ""
        echo "Commands:"
        echo "  setup    — First-time setup (dirs, JWT keys, secret files)"
        echo "  start    — Start all Docker services"
        echo "  stop     — Stop all services"
        echo "  restart  — Rolling restart (zero-downtime)"
        echo "  migrate  — Run Prisma migrations"
        echo "  seed     — Seed database with patterns + admin"
        echo "  logs     — Tail service logs (optional: service name)"
        echo "  status   — Show service health"
        echo "  backup   — Backup PostgreSQL database"
        ;;
esac
