# Commit-Spickzettel

## Nachrichten

| Anfang | Wann | Beispiel |
| --- | --- | --- |
| `docs(spec):` | Die Spec ändert sich | `docs(spec): add R5 delete entry` |
| `test:` | Ein Test kommt dazu | `test: cover R5 delete entry` |
| `feat:` | Ein Feature ist fertig | `feat: delete entry (R5)` |
| `fix:` | Ein Bug ist repariert | `fix: reject empty name (R1.2)` |
| `chore:` | Aufräumen, Konfiguration | `chore: add .gitignore for secrets` |

Erste Zeile höchstens 70 Zeichen, Englisch oder Deutsch, aber im Team einheitlich.

## Der normale Ablauf

```sh
git checkout -b feat/mein-feature   # neuer Branch
# ... arbeiten, Tests grün ...
git add -A
git commit -m "feat: ... (R5)"
git push -u origin feat/mein-feature
# dann auf GitHub: Pull Request öffnen, Checkliste ausfüllen
```

## Wenn etwas schiefgeht

```sh
git status                    # was ist geändert?
git diff                      # was genau?
git checkout -- .             # alles Ungespeicherte verwerfen, zurück zum letzten Commit
git checkout -- tests/        # nur den Testordner zurücksetzen (z. B. nach KI-Unfall)
git log --oneline             # welche Stände gibt es?
git checkout <id>             # alten Stand ansehen
git checkout main             # zurück zum Hauptbranch
git stash                     # Änderungen kurz beiseitelegen
git stash pop                 # ... und wieder holen
```

Alle Befehle kann die KI für euch ausführen. Sagt, was ihr wollt: „Verwirf alles seit dem letzten Commit.“
