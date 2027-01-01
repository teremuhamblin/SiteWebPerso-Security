#!/usr/bin/env bash
# 🔒 scan-ssl.sh — certificat TLS, protocole et expiration (v1.1.0)
set -uo pipefail

host="${1:-}"
host="${host#https://}"; host="${host#http://}"; host="${host%%/*}"; host="${host%%:*}"
if [[ ! "$host" =~ ^[A-Za-z0-9.-]+$ ]]; then
  echo "Usage: $0 <exemple.com>" >&2; exit 2
fi
command -v openssl >/dev/null || { echo "❌ openssl introuvable" >&2; exit 2; }

echo "🔒 TLS — $host:443"
cert="$(echo | openssl s_client -connect "$host:443" -servername "$host" 2>/dev/null)" || true
if ! grep -q "BEGIN CERTIFICATE" <<<"$cert"; then
  echo "❌ Aucun certificat récupéré pour $host" >&2; exit 1
fi
grep -E "Protocol|Cipher" <<<"$cert" | head -2 || true
openssl x509 -noout -subject -issuer -dates <<<"$cert"
if openssl x509 -noout -checkend 2592000 <<<"$cert" >/dev/null; then
  echo "✅ Certificat valide encore au moins 30 jours"
else
  echo "⚠️  Certificat expiré ou expirant sous 30 jours"; exit 1
fi
