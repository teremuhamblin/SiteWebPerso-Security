<p align="center"><img src="assets/banner.svg" alt="🛡️ SiteWebPerso-Security" width="100%"></p>

# 🛡️ SiteWebPerso-Security

<p align="center">
<a href="https://github.com/teremuhamblin/SiteWebPerso-Security/actions/workflows/ci.yml"><img alt="✅ CI" src="https://github.com/teremuhamblin/SiteWebPerso-Security/actions/workflows/ci.yml/badge.svg"></a>
<a href="https://github.com/teremuhamblin/SiteWebPerso-Security/actions/workflows/codeql.yml"><img alt="🔎 CodeQL" src="https://github.com/teremuhamblin/SiteWebPerso-Security/actions/workflows/codeql.yml/badge.svg"></a>
<a href="https://github.com/teremuhamblin/SiteWebPerso-Security/releases/latest"><img alt="🚀 Release" src="https://img.shields.io/github/v/release/teremuhamblin/SiteWebPerso-Security?color=2ea44f&label=release"></a>
<img alt="📌 Version" src="https://img.shields.io/badge/version-v1.1.0-0969da">
<img alt="🐚 Bash" src="https://img.shields.io/badge/Bash-scanners-4EAA25?logo=gnubash&logoColor=white">
<a href="LICENSE"><img alt="📄 Licence" src="https://img.shields.io/github/license/teremuhamblin/SiteWebPerso-Security?color=8250df"></a>
</p>

> 🔐 **Centre de sécurité de l’écosystème SiteWebPerso** : scanners Bash testés, configurations durcies, documentation et dashboard web.

## ✨ Nouveautés v1.1.0

- 🧪 Scanners avancés : validation d’URL, timeouts, codes de sortie explicites
- 🚦 `scanner/scan-all.sh` : audit complet en une commande
- 🌐 Dashboard web publié via **GitHub Pages**
- ✅ CI et 🔎 CodeQL avec badges dynamiques
- 🧹 Version unifiée ; typo `security-headets` → `security-headers`

## 🚀 Démarrage rapide

```bash
git clone https://github.com/teremuhamblin/SiteWebPerso-Security.git
cd SiteWebPerso-Security
bash scanner/scan-all.sh https://example.com
```

| Commande | 🎯 Rôle |
|---|---|
| `bash scanner/scan-headers.sh <url>` | 🧱 En-têtes HTTP |
| `bash scanner/scan-ssl.sh <hôte>` | 🔒 Certificat TLS |
| `bash scanner/scan-endpoints.sh <url>` | 🚪 Endpoints sensibles |
| `bash scanner/scan-all.sh <url>` | 🚦 Audit complet |
| `bash tests/test-scanners.sh` | 🧪 Tests locaux |

> ⚠️ N’auditez que vos sites ou ceux autorisés par écrit.

## 🗺️ Architecture

```mermaid
flowchart LR
    A[🌐 Site audité] --> B[🚦 scan-all.sh]
    B --> C[🧱 Headers]
    B --> D[🔒 TLS]
    B --> E[🚪 Endpoints]
    C & D & E --> F[📊 Rapport]
    G[⚙️ config/] --> B
    H[🌐 Dashboard Pages] --> I[📚 Docs]
    J[✅ CI + 🔎 CodeQL] --> K[🚀 Release]
```

## 📁 Dossiers

| Dossier | Contenu |
|---|---|
| [`scanner/`](scanner/README.md) | 🐚 Scripts d’audit |
| [`config/`](config/README.md) | ⚙️ JSON de durcissement |
| [`dashboard/`](dashboard/README.md) | 🌐 Centre de contrôle |
| [`docs/`](docs/README.md) | 📚 Guides + Pages |
| [`security/`](security/README.md) | 🛡️ Politiques |
| [`tests/`](tests/README.md) | 🧪 Tests |
| [`.github/`](.github/AUTOMATION.md) | 🤖 Automatisation |

## 🌐 Écosystème

- 🏠 [SiteWebPerso](https://github.com/teremuhamblin/SiteWebPerso) · 🎨 [Client](https://github.com/teremuhamblin/SiteWebPerso-Client) · 🖥️ [Server](https://github.com/teremuhamblin/SiteWebPerso-Server)
- 🛠️ [Tools](https://github.com/teremuhamblin/SiteWebPerso-Tools) · 📦 [Assets](https://github.com/teremuhamblin/SiteWebPerso-Assets) · 🤖 [Automation](https://github.com/teremuhamblin/SiteWebPerso-Automation)

## 🤝 Contribuer & sécurité

- 📖 [CONTRIBUTING.md](CONTRIBUTING.md) · 💬 [Discussions](https://github.com/teremuhamblin/SiteWebPerso-Security/discussions) · 🆘 [SUPPORT.md](SUPPORT.md)
- 🔐 Vulnérabilité : [SECURITY.md](SECURITY.md), jamais en issue publique.
- 📜 [CHANGELOG.md](CHANGELOG.md) · 🧭 [ROADMAP.md](ROADMAP.md)

<p align="center">🛡️ <b>v1.1.0</b> · Écosystème SiteWebPerso · 📄 MIT</p>

## 🧭 Exploitation des scanners en CI

- Traiter tout code de sortie non nul comme un échec d'audit, jamais comme un simple avertissement : la CI doit échouer avant publication.
- Conserver la sortie complète du scanner en artefact du run pour pouvoir comparer deux audits et prouver la correction.
- Ne lancer les scanners que sur des URL que l'on possède ou pour lesquelles on dispose d'une autorisation écrite.
- Après correction d'un en-tête (CSP, HSTS, X-Content-Type-Options), relancer l'audit complet plutôt que le seul contrôle corrigé, les en-têtes interagissant entre eux.
