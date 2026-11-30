# 03 Schritt 1: Die Spec

Die Spec ist eine Datei namens `SPEC.md` im Hauptordner eures Projekts. Sie beschreibt, was die App tun soll, nicht wie sie es tut. Sie ist die einzige Stelle, an der das steht. Wenn Spec und App sich widersprechen, hat die Spec recht, und die App wird geändert.

Eine gute Spec hat drei Eigenschaften:

1. **Nummerierte Anforderungen.** Jede Regel bekommt eine Nummer: R1, R2, R3. So könnt ihr in Prompts, Tests und Commits sagen „R3“ statt „das mit dem Verschmelzen“.
2. **Beispiele statt Adjektive.** „Die App soll schnell und intuitiv sein“ kann niemand prüfen. „Nach dem Klick auf Speichern erscheint der Eintrag oben in der Liste“ kann jeder prüfen, auch ein Test.
3. **Vorher und nachher.** Die stärkste Form eines Beispiels ist eine Tabelle: Ausgangslage, Aktion, Ergebnis.

So sieht das im Beispielprojekt twenty48 aus, einem 2048-Spiel. Das ist eine einzige Anforderung von zehn:

```markdown
### R3 Verschmelzen

- R3.1 Zwei gleiche Kacheln, die nach dem Schieben nebeneinander liegen, verschmelzen zur Summe.
- R3.2 Jede Kachel nimmt pro Zug an höchstens einer Verschmelzung teil.
- R3.3 Bei drei gleichen Kacheln verschmilzt das Paar, das der Wand näher ist.

| Linie vorher | Linie nachher | Punkte | Regel |
| --- | --- | --- | --- |
| 2 2 0 0 | 4 0 0 0 | 4 | R3.1 |
| 2 2 2 2 | 4 4 0 0 | 8 | R3.2 |
| 2 2 2 0 | 4 2 0 0 | 4 | R3.3 |
```

Die Tabelle ist der Trick. Wer nur R3.1 liest, baut die Regel oft falsch und lässt `2 2 2 2` zu `8 0 0 0` werden. Die Zeile mit `4 4 0 0` macht den Fehler unmöglich, und sie wird später wortwörtlich zum Test.

Für eure App reichen am Samstag fünf bis zehn Anforderungen auf einer Seite. Schreibt sie so, wie ihr sie einem Freund erklären würdet. Die KI kann euch beim Formulieren helfen, aber die Entscheidungen trefft ihr: Was passiert, wenn das Feld leer ist? Was, wenn zwei Leute gleichzeitig klicken? Jede Frage, die ihr jetzt beantwortet, ist ein Bug, der nicht entsteht.

Häufige Fehler:

- Die Spec beschreibt Technik („benutzt eine Datenbank“) statt Verhalten („Einträge sind nach einem Neustart noch da“).
- Die Spec wird einmal geschrieben und dann nie wieder angefasst. Richtig: Jede neue Idee geht zuerst in die Spec, dann in den Code.
- Die Spec steht nur im Chat mit der KI. Der Chat ist morgen weg, die Datei nicht.

Die Vorlage: [vorlagen/SPEC.md](vorlagen/SPEC.md). Die vollständige Spec des Beispielprojekts: [SPEC.md](../../SPEC.md) im Hauptordner.
