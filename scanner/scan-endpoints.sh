#!/usr/bin/env bash
# 🚪 scan-endpoints.sh — endpoints sensibles exposés (v1.1.0)
set -uo pipefail

base="${1:-}"; base="${base%/}"
if [[ ! "$base" =~ ^https?://[^[:space:]]+$ ]]; then
  echo "Usage: $0 <https://exemple.com>" >&2; exit 2
fi
command -v curl >/dev/null || { echo "❌ curl introuvable" >&2; exit 2; }

endpoints=(admin login api backup config .env .git/config phpinfo.php)
echo "🚪 Endpoints sensibles — $base"
exposed=0
for ep in "${endpoints[@]}"; do
  code="$(curl -o /dev/null -s --max-time 10 --proto '=http,https' -w '%{http_code}' "$base/$ep" || echo 000)"
  case "$code" in
    200) echo "🔴 EXPOSÉ  $base/$ep -> $code"; exposed=$((exposed + 1)) ;;
    401|403) echo "🟡 Protégé $base/$ep -> $code" ;;
    *) echo "🟢 Absent  $base/$ep -> $code" ;;
  esac
done
echo "📊 $exposed endpoint(s) exposé(s) sur ${#endpoints[@]}"
[[ "$exposed" -eq 0 ]]
