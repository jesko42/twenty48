# 07 Schritt 5: Das Qualitätsgate

Das Gate ist die Liste der Dinge, die stimmen müssen, bevor ihr etwas „fertig“ nennt. Nicht „ich glaube, es geht“, sondern eine feste Liste, immer dieselbe, für jedes Feature. Bei einem Profi läuft die Liste automatisch bei jedem Pull Request, und `main` nimmt nichts an, bei dem ein Punkt rot ist. Bei euch reicht am Wochenende die Liste von Hand, am besten als Prompt an die KI.

Das Gate für eure App:

- [ ] Alle Tests grün, nicht nur die neuen
- [ ] Die App startet frisch, ohne Fehlermeldung im Terminal oder in der Browser-Konsole
- [ ] Jede Anforderung der Spec ist einmal von Hand ausprobiert, mit einem Beispiel aus der Tabelle
- [ ] Ein Mitglied eines anderen Teams hat zwei Minuten versucht, die App kaputtzumachen
- [ ] Kein Passwort, kein API-Schlüssel, kein Token im Code oder im Git
- [ ] Die KI hat erklärt, was sie geändert hat, und ihr habt es verstanden
- [ ] Commit ist gemacht, Branch ist gepusht

Der Prompt, der die ersten beiden Punkte erledigt:

```markdown
Führ alle Tests aus und starte die App einmal frisch. Zeig mir beide Ausgaben vollständig.
Wenn etwas rot ist oder eine Warnung erscheint: nicht reparieren, erst mir zeigen.
```

Das „nicht reparieren“ ist Absicht. Eine KI, die einen roten Test sieht, neigt dazu, den Test zu ändern statt den Code. Ihr wollt den Fehler erst sehen und dann entscheiden.

Was Profis zusätzlich automatisch prüfen lassen, in zwei Sätzen: Ein Dienst wie GitHub Actions baut bei jedem Pull Request die App auf einem frischen Rechner, lässt alle Tests laufen, prüft den Stil des Codes und sucht nach typischen Fehlern. Das Ergebnis erscheint als grüne oder rote Ampel direkt am Pull Request, und der Merge-Knopf ist gesperrt, solange eine Ampel rot ist. Im Beispielprojekt twenty48 sind das fünf Ampeln. Eine davon wird rot, wenn jemand `2 2 2 2` zu `8 0 0 0` werden lässt, egal wie harmlos die Änderung aussieht.
