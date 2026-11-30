# 06 Schritt 4: Git und GitHub

Git kennt ihr vom Freitag. Hier geht es nur um die Gewohnheit, die aus Git ein Sicherheitsnetz macht: **Nach jedem grünen Schritt ein Commit.** Nicht am Abend, nicht wenn alles fertig ist, sondern sobald ein Test grün ist. Dann könnt ihr jederzeit zu einem Stand zurück, der funktioniert hat, egal was die KI danach anrichtet.

Die Commit-Nachricht sagt, was sich ändert und warum. Ein bewährtes Muster, das auch die KI versteht:

| Anfang | Wann | Beispiel |
| --- | --- | --- |
| `docs(spec):` | Die Spec ändert sich | `docs(spec): add R11 undo` |
| `test:` | Ein Test kommt dazu | `test: cover R11 undo` |
| `feat:` | Ein Feature ist fertig | `feat: implement undo (R11)` |
| `fix:` | Ein Bug ist repariert | `fix: no double merge in a row (R3.2)` |

Drei Commits in dieser Reihenfolge, Spec, Test, Feature, erzählen im Log die ganze Geschichte eines Features. Wer später `git log` liest, sieht nicht nur was, sondern wie ihr gearbeitet habt.

Für jedes Feature ein eigener Branch, zum Beispiel `feat/undo`. Der Hauptbranch `main` enthält nur, was fertig und grün ist. Ist das Feature fertig, kommt es als Pull Request auf GitHub zurück nach `main`. Der Pull Request ist der Moment, in dem jemand anderes draufschaut, ein Teammitglied oder eine Mentorin. Dazu gehört eine kurze Checkliste: [vorlagen/PULL_REQUEST_CHECKLISTE.md](vorlagen/PULL_REQUEST_CHECKLISTE.md).

Warum der Umweg, wenn man auch direkt auf `main` arbeiten kann: Weil ihr am Samstagnachmittag zu dritt gleichzeitig an der App arbeitet, und weil die KI schnell ist. Ohne Branch überschreibt die eine Person die Arbeit der anderen, mit Branch merged Git das zusammen und sagt euch, wo es sich widerspricht.

Wenn etwas schiefgeht:

```sh
git status                  # was ist gerade geändert?
git diff                    # was genau?
git checkout -- .           # alle ungespeicherten Änderungen verwerfen, zurück zum letzten Commit
git log --oneline           # welche Stände gibt es?
git checkout <commit-id>    # einen alten Stand anschauen
```

Die KI kann alle diese Befehle für euch ausführen. Sagt ihr, was ihr wollt: „Zurück zum letzten Commit, bei dem die Tests grün waren.“ Mehr dazu im [Commit-Spickzettel](vorlagen/COMMIT-SPICKZETTEL.md).
