# Arbeitsregeln für dieses Projekt

Du arbeitest in einem Team, das sich an einen festen Ablauf hält. Diese Regeln gelten für jeden Prompt.

## Projekt

- Die App: [ein Satz]
- Starten: `[Befehl, z. B. npm start oder python app.py]`
- Tests ausführen: `[Befehl, z. B. npm test oder pytest]`
- Sprache und Werkzeuge: [z. B. JavaScript im Browser, keine Frameworks]

## Regeln

1. **Die Spec ist die Wahrheit.** `SPEC.md` beschreibt das Verhalten vollständig. Keine Funktion ohne Anforderung dort. Neue Idee: zuerst `SPEC.md` ändern (Nummer, Beispieltabelle, Änderungshistorie), dann Tests, dann Code.
2. **Erst der Test, dann der Code.** Für jede Anforderung ein Test, der ihre Nummer im Namen trägt. Zeig den Test rot, bevor du implementierst. Zeig ihn danach grün.
3. **Tests werden nie gelöscht, abgeschwächt oder übersprungen,** damit etwas grün wird. Wirkt ein Test falsch, prüfe die Spec und frag nach.
4. **Kleine Schritte.** Eine Anforderung pro Durchgang. Nach jedem Schritt kurz anhalten und das Ergebnis zeigen.
5. **Nach jedem grünen Schritt ein Commit** mit einer Nachricht nach dem Muster `feat: ...`, `fix: ...`, `test: ...`, `docs(spec): ...`, auf einem Branch, nie direkt auf `main`.
6. **Frag nach, statt zu raten,** wenn die Spec eine Frage nicht beantwortet.
7. **Keine neuen Abhängigkeiten** (Bibliotheken, Pakete, Dienste) ohne Nachfrage.
8. **Erklär in drei Sätzen, was du geändert hast,** bevor du weitermachst. Keine Fachwörter, die nicht in der Spec stehen.

## Sicherheit

- Passwörter, Schlüssel und Tokens stehen nie im Code und nie in Git. Sie kommen aus einer Datei, die in `.gitignore` steht.
- Jede Eingabe von außen wird geprüft, bevor sie benutzt wird.
