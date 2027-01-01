#!/usr/bin/env bash
# 🚦 scan-all.sh — audit complet headers + TLS + endpoints (v1.1.0)
set -uo pipefail

url="${1:-}"
if [[ ! "$url" =~ ^https?://[^[:space:]]+$ ]]; then
  echo "Usage: $0 <https://exemple.com>" >&2; exit 2
fi
dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
status=0
echo "🚦 Audit complet — $url"
bash "$dir/scan-headers.sh" "$url" || status=1
echo
if [[ "$url" == https://* ]]; then
  bash "$dir/scan-ssl.sh" "$url" || status=1
else
  echo "⚠️  HTTP non chiffré : scan TLS ignoré, passez en HTTPS"; status=1
fi
echo
bash "$dir/scan-endpoints.sh" "$url" || status=1
echo
if [[ "$status" -eq 0 ]]; then echo "✅ Audit terminé : aucun problème bloquant"; else echo "⚠️  Audit terminé avec des points à corriger"; fi
exit "$status"
