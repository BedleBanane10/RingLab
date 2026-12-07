# RingLab

Native iOS-App für den Anko Smart Ring V114 (JRing / 56ff), entwickelt auf Basis von PulseLoop.

## IPA herunterladen

[![RingLab.ipa herunterladen](https://img.shields.io/badge/IPA-RingLab%20herunterladen-167a52?style=for-the-badge&logo=apple)](https://github.com/BedleBanane10/RingLab/releases/latest/download/RingLab.ipa)

**[Alle Versionen und Änderungsinformationen](https://github.com/BedleBanane10/RingLab/releases)** · [Build-Status](https://github.com/BedleBanane10/RingLab/actions/workflows/ringlab-preview.yml)

Jeder erfolgreiche App-Build auf `main` wird als eigenes GitHub-Release mit der Datei `RingLab.ipa` veröffentlicht. Der Download oben führt immer zum zuletzt veröffentlichten Build, ohne ZIP-Umweg. Preview bedeutet: Hardwaretests können noch ausstehen.

Falls das erste Release noch nicht veröffentlicht ist: [bereits erfolgreich gebautes v0.2 (ZIP)](https://github.com/BedleBanane10/RingLab/actions/runs/47692022680/artifacts/16006125221) (GitHub-Anmeldung erforderlich, zeitlich begrenzt).

### Installation

1. IPA herunterladen.
2. In SideStore oder LiveContainer importieren. Die IPA ist unsigniert; dein Sideloading-Setup übernimmt die Installation.
3. RingLab öffnen und den Anko Smart Ring verbinden.

iOS 18+, ARM64. Bestehende Installation möglichst aktualisieren statt löschen; vor Änderungen ein lokales Backup erstellen. Hintergrundbetrieb und Apple Health hängen von der Installation und den verfügbaren Berechtigungen ab.

## Aktueller Stand

- RingLab v0.1: Anko V114 erkannt; Installation und Bluetooth-Verbindung auf iPhone bestätigt.
- RingLab v0.2: periodische Historienabfrage, Messlückenerkennung, verbesserter Sync-Status, erweitertes Diagnoseprotokoll und experimentelles Gestenlabor.
- Gesundheitsdaten, Schlaf, Schritte, Training und optionaler KI-Coach aus PulseLoop. Sensorverfügbarkeit hängt vom Ring ab.
- Gesten, Hintergrundbetrieb und die neue Version müssen noch am Anko getestet werden.

[Änderungen v0.2](docs/ringlab-v0.2.md) · [Entwicklungsregeln](AGENTS.md) · [JRing-Protokoll](docs/hardware/jring.md) · [Architektur](docs/project/architecture.md)

## Entwicklung

| Ordner | Inhalt |
| --- | --- |
| `PulseLoop/` | SwiftUI-App, Bluetooth-Treiber, Datenspeicherung |
| `PulseLoop.xcodeproj/` | Xcode-Projekt |
| `PulseLoopTests/` | Automatisierte Tests |
| `docs/` | Technische Referenzen |
| `.github/workflows/` | IPA-Veröffentlichung, CI, SwiftLint |

Die ursprünglichen Treiber und Erweiterungs-Targets bleiben erhalten. Die leichte IPA enthält keine App-Erweiterungen. CI-Tests und SwiftLint laufen separat; ein veröffentlichter Preview-Build ist kein Nachweis bestandener Hardwaretests. Keine echten Gesundheitsdaten, Diagnoseexports oder Zugangsdaten in dieses öffentliche Repo einchecken.

## Herkunft und Lizenz

RingLab ist eine modifizierte Version von **PulseLoop by Saksham Bhutani** und Mitwirkenden: [Originalprojekt](https://github.com/saksham2001/PulseLoopiOS), [Mitwirkende](docs/project/contributors.md), [CC BY 4.0](LICENSE) ([Lizenztext online](https://creativecommons.org/licenses/by/4.0/)). Die Änderungen betreffen Anko-Erkennung, Diagnose, Synchronisierung, Gestenexperimente und Sideloading-Builds. Die Originaldokumentation ist [hier](https://saksham2001.github.io/PulseLoopiOS/) verfügbar. Kein Medizinprodukt; Messwerte und abgeleitete Schätzungen können ungenau sein.
