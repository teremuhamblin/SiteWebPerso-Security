#!/usr/bin/env bash
# 🧱 scan-headers.sh — vérifie les en-têtes HTTP de sécurité (v1.1.0)
set -uo pipefail

url="${1:-}"
if [[ ! "$url" =~ ^https?://[^[:space:]]+$ ]]; then
  echo "Usage: $0 <https://exemple.com>" >&2; exit 2
fi
command -v curl >/dev/null || { echo "❌ curl introuvable" >&2; exit 2; }

headers="$(curl -sSI --max-time 15 --proto '=http,https' "$url")" || {
  echo "❌ Impossible de joindre $url" >&2; exit 1; }

echo "🧱 En-têtes de sécurité — $url"
missing=0
for h in Content-Security-Policy Strict-Transport-Security X-Content-Type-Options X-Frame-Options Referrer-Policy Permissions-Policy; do
  if grep -qi "^$h:" <<<"$headers"; then
    echo "✅ $h"
  else
    echo "⚠️  Manquant : $h"; missing=$((missing + 1))
  fi
done
echo "📊 $((6 - missing))/6 en-têtes présents"
[[ "$missing" -eq 0 ]]
