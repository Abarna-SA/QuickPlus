#!/bin/bash
# ═══════════════════════════════════════
# Quick+ PhishGuard — SSL Certificate Generation
# For development and staging environments
# ═══════════════════════════════════════
#
# Usage:
#   chmod +x scripts/generate_ssl.sh
#   ./scripts/generate_ssl.sh
#
# This generates a self-signed certificate for local/staging use.
# For production, use Let's Encrypt / Certbot instead.

set -e

SSL_DIR="nginx/ssl"
DOMAIN="${1:-localhost}"
DAYS=365

echo "╔══════════════════════════════════════╗"
echo "║  Quick+ SSL Certificate Generator   ║"
echo "╚══════════════════════════════════════╝"
echo ""
echo "Domain: ${DOMAIN}"
echo "Output: ${SSL_DIR}/"
echo "Valid:  ${DAYS} days"
echo ""

# Create output directory
mkdir -p "${SSL_DIR}"

# Generate private key
openssl genrsa -out "${SSL_DIR}/privkey.pem" 2048
echo "✅ Private key generated"

# Generate self-signed certificate
openssl req -new -x509 \
  -key "${SSL_DIR}/privkey.pem" \
  -out "${SSL_DIR}/fullchain.pem" \
  -days "${DAYS}" \
  -subj "/C=IN/ST=India/L=Mumbai/O=QuickPlus/CN=${DOMAIN}" \
  -addext "subjectAltName=DNS:${DOMAIN},DNS:*.${DOMAIN},IP:127.0.0.1"

echo "✅ Certificate generated (${DAYS} days)"

# Generate DH params (for forward secrecy)
openssl dhparam -out "${SSL_DIR}/dhparam.pem" 2048
echo "✅ DH parameters generated"

# Verify
openssl x509 -in "${SSL_DIR}/fullchain.pem" -noout -text | grep -E "Subject:|DNS:" | head -3
echo ""
echo "═══════════════════════════════════════"
echo "Files created:"
echo "  ${SSL_DIR}/privkey.pem    (private key)"
echo "  ${SSL_DIR}/fullchain.pem  (certificate)"
echo "  ${SSL_DIR}/dhparam.pem    (DH params)"
echo ""
echo "⚠️  These are SELF-SIGNED certificates."
echo "    For production, use Let's Encrypt:"
echo "    certbot certonly --webroot -w /var/www/html -d ${DOMAIN}"
echo "═══════════════════════════════════════"
