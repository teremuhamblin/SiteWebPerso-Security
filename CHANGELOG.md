# 📜 Changelog — SiteWebPerso-Security

Format inspiré de [Keep a Changelog](https://keepachangelog.com/fr/1.1.0/), versions [SemVer](https://semver.org/lang/fr/).

## 🚀 [v1.1.0] — 2027-01-01

### ✨ Ajouté
- 🚦 `scanner/scan-all.sh` : audit complet en une commande
- 🌐 Dashboard web publié via GitHub Pages (`docs/index.html`)
- 🧪 Tests automatisés des scanners (`tests/test-scanners.sh`)
- 🤖 `.github` complet : CI, CodeQL, Dependabot, templates, CODEOWNERS
- 🎨 Bannière SVG, badges dynamiques, diagramme Mermaid
- 📚 README courts dans chaque dossier, SECURITY/CONTRIBUTING/SUPPORT

### 🔧 Modifié
- 🧪 Scanners avancés : validation, timeouts, scores, codes de sortie
- 📝 README racine réécrit (≤ 150 lignes), version unifiée v1.1.0
- 🧱 En-têtes de sécurité durcis (CSP, HSTS preload, COOP/CORP)

### 🐛 Corrigé
- Typo `config/security-headets.json` → `config/security-headers.json`
- Version incohérente « v5.0.0 » du README (réel : v1.0.0 → v1.1.0)
- En-têtes parasites `###### fichier >> markdown` supprimés

## 🌱 [v1.0.0] — Release initiale
- Scanners headers, SSL et endpoints ; configurations JSON
- Documentation et structure de base du dépôt

## 🔭 Prévu
- **v1.2.0** : multi-environnements dev/test/prod, alerting webhook
- **v2.0.0** : SOC minimal, corrélation d’événements, scoring de risque
