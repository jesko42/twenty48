# 11 Das Beispiel twenty48

Das Repo, in dem dieses Handbuch liegt, ist selbst das Beispiel: ein 2048-Spiel fürs Terminal, geschrieben in C++ mit Claude Code, nach genau der Methode aus diesem Handbuch. C++ ist eine Sprache, die als schwer gilt und in der Industrie für Autos, Flugzeuge und Betriebssysteme benutzt wird. Der Punkt ist: Die Methode ist dieselbe wie bei eurer Web-App. Nur die Ampeln sind strenger.

Was man sich anschauen sollte, in dieser Reihenfolge:

| Datei | Was man sieht |
| --- | --- |
| [SPEC.md](../../SPEC.md) | Zehn Anforderungen mit Beispieltabellen. R3 ist die aus Kapitel 03. |
| [CLAUDE.md](../../CLAUDE.md) | Die Regeldatei. Abschnitt 0 beschreibt den Aufbau, Abschnitte 1 bis 6 die Regeln. |
| [tests/test_row.cpp](../../tests/test_row.cpp) | Die Spec-Tabelle als Test, Zeile für Zeile. |
| [scripts/check.sh](../../scripts/check.sh) | Das Gate als ein Befehl: Format, Build ohne Warnungen, Tests, Analyse. |
| [.github/workflows/ci.yml](../../.github/workflows/ci.yml) | Dasselbe Gate automatisch bei jedem Pull Request, fünf Ampeln. |
| Branch `demo/feature-undo` | Ein Feature in drei Commits: `docs(spec)`, `test(game)`, `feat(game)`. |
| Branch `demo/vibe-bug` | Ein „harmloses Refactoring“, das die Spec verletzt. Drei von fünf Ampeln rot. |

Der Git-Log von `demo/feature-undo` ist der Kern des Vortrags:

```
feat(game): implement undo (R11) and key u in the terminal UI
test(game): cover undo (R11.1 to R11.4)
docs(spec): add R11 undo and key u in R10.1
```

Erst die Spec, dann der Test, dann der Code. Wer das in seinem eigenen Log sieht, arbeitet wie ein Profi, egal in welcher Sprache und mit welchem Tool.

Wer das Spiel ausprobieren will:

```sh
git clone https://github.com/jesko42/twenty48.git
cd twenty48
cmake --preset dev && cmake --build --preset dev && ctest --preset dev
./build/dev/twenty48
```

Voraussetzungen und Details stehen in der [README](../../README.md). Wer kein C++ auf dem Rechner hat, muss nichts installieren: Die Spec, die Regeln und die Tests kann man auch so lesen, und darum geht es.
