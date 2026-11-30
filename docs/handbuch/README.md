# Methodenhandbuch: Vom Vibe Coding zum AI Engineering

Für das VibeCoding-Wochenende im CULTRA, 11. bis 13. Dezember 2026. Geschrieben für Teilnehmende
zwischen 14 und 27, mit oder ohne Programmierkenntnisse, und für die Mentorinnen und Mentoren,
die sie begleiten. Lizenz: MIT, wie das ganze Repo.

Das Handbuch ist in Kapitel aufgeteilt, damit man einzelne Teile ausdrucken oder verlinken kann.
Die Vorlagen unter `vorlagen/` sind zum Kopieren in das eigene Projekt gedacht.
`scripts/build-handbuch.sh` fügt alles zu einer Datei und einem PDF zusammen; die aktuelle Fassung liegt als [HANDBUCH.pdf](HANDBUCH.pdf) bei.

| Kapitel | Inhalt | Für wen |
| --- | --- | --- |
| [01 Worum es geht](01-worum-es-geht.md) | Die drei Dateien, die alles ändern | alle |
| [02 Der Ablauf](02-der-ablauf.md) | Fünf Schritte von der Idee zum Pull Request, Zeitplan fürs Wochenende | alle |
| [03 Schritt 1: Die Spec](03-spec.md) | Anforderungen aufschreiben, mit Beispielen | Teams |
| [04 Schritt 2: Regeln für die KI](04-regeln-fuer-die-ki.md) | Die Regeldatei, toolneutral | Teams |
| [05 Schritt 3: Tests zuerst](05-tests-zuerst.md) | Rot sehen, dann grün | Teams |
| [06 Schritt 4: Git und GitHub](06-git-und-github.md) | Commit nach jedem grünen Schritt, Branch, Pull Request | Teams |
| [07 Schritt 5: Das Qualitätsgate](07-qualitaetsgate.md) | Die Liste vor dem Wort „fertig“ | Teams |
| [08 Break the App reparieren](08-break-the-app-reparieren.md) | Jeder Bug ist eine fehlende Anforderung | Teams |
| [09 Prompts, die funktionieren](09-prompts.md) | Sammlung zum Kopieren | Teams |
| [10 Für Mentorinnen und Mentoren](10-fuer-mentorinnen-und-mentoren.md) | Woran man erkennt, dass ein Team auf Kurs ist | Mentoring |
| [11 Das Beispiel twenty48](11-beispiel-twenty48.md) | So sieht es bei einem Profi aus | alle |

Vorlagen:

| Datei | Zweck |
| --- | --- |
| [vorlagen/SPEC.md](vorlagen/SPEC.md) | Gerüst für die eigene Spec |
| [vorlagen/AGENTS.md](vorlagen/AGENTS.md) | Regeldatei für die KI, umbenennen je nach Tool |
| [vorlagen/PULL_REQUEST_CHECKLISTE.md](vorlagen/PULL_REQUEST_CHECKLISTE.md) | Checkliste für jeden Pull Request |
| [vorlagen/COMMIT-SPICKZETTEL.md](vorlagen/COMMIT-SPICKZETTEL.md) | Commit-Nachrichten und Git-Befehle für den Notfall |
| [vorlagen/QUALITY-CHECK-BOGEN.md](vorlagen/QUALITY-CHECK-BOGEN.md) | Bogen für den Quality Check am Sonntag |
