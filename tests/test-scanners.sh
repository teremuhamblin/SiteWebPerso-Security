#!/usr/bin/env bash
# 🧪 Tests des scanners : validation, serveur local, codes de sortie.
set -uo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.." || exit 2
fail=0
check() { if [[ "$2" -eq "$3" ]]; then echo "✅ $1"; else echo "❌ $1 (attendu $3, obtenu $2)"; fail=1; fi; }

bash scanner/scan-headers.sh >/dev/null 2>&1; check "headers sans URL -> 2" $? 2
bash scanner/scan-headers.sh "pas-une-url" >/dev/null 2>&1; check "headers URL invalide -> 2" $? 2
bash scanner/scan-ssl.sh "hôte invalide!" >/dev/null 2>&1; check "ssl hôte invalide -> 2" $? 2
bash scanner/scan-endpoints.sh >/dev/null 2>&1; check "endpoints sans URL -> 2" $? 2
bash scanner/scan-all.sh >/dev/null 2>&1; check "scan-all sans URL -> 2" $? 2
for s in scanner/*.sh; do bash -n "$s"; check "syntaxe $s" $? 0; done

# Serveur local sur un dossier vide : aucun endpoint ne doit exister.
# (Servir la racine du dépôt exposerait /config en 200.)
tmpdir="$(mktemp -d)"
serve_dir="$tmpdir"
# Sous Windows/Git Bash, Python attend un chemin Windows (C:\...).
if command -v cygpath >/dev/null 2>&1; then serve_dir="$(cygpath -w "$tmpdir")"; fi
python3 -m http.server 18099 --bind 127.0.0.1 --directory "$serve_dir" >/dev/null 2>&1 &
server=$!
trap 'kill "$server" 2>/dev/null || true; rm -rf "$tmpdir"' EXIT
for _ in 1 2 3 4 5 6 7 8 9 10; do
  curl -s -o /dev/null --max-time 2 http://127.0.0.1:18099/ && break
  sleep 1
done
out="$(bash scanner/scan-headers.sh http://127.0.0.1:18099/ 2>&1)"; code=$?
[[ "$out" == *"en-têtes présents"* ]]; check "headers rapport local" $? 0
check "headers manquants -> 1" "$code" 1
bash scanner/scan-endpoints.sh http://127.0.0.1:18099 >/dev/null 2>&1; check "endpoints absents -> 0" $? 0
exit "$fail"
