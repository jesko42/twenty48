# 08 Break the App reparieren

Am Samstagvormittag habt ihr eure Apps gegenseitig kaputtgemacht. Jetzt habt ihr eine Liste von Fehlern. Die Versuchung ist, die KI zu bitten: „Repariere das.“ Das geht schnell, und morgen ist der Fehler wieder da, in anderer Form. Der bessere Weg hat drei Schritte, und er ist derselbe wie bei einem neuen Feature:

1. **Jeder Bug ist eine fehlende Anforderung.** Fragt euch: Welche Regel in der Spec hätte das verhindert? Meist gibt es keine. Dann schreibt ihr sie, mit dem Fehlerfall als Beispiel in der Tabelle. „R7.3 Ein leerer Name wird abgelehnt, das Feld bleibt markiert.“
2. **Ein Test, der den Bug nachstellt.** Die KI schreibt einen Test genau für diesen Fall. Er ist rot, weil der Bug ja da ist. Das ist der Beweis, dass ihr den richtigen Fehler getroffen habt.
3. **Der Fix.** Jetzt erst repariert die KI, bis der Test grün ist. Der Test bleibt für immer im Projekt. Kommt der Bug zurück, wird er rot, bevor ihn jemand anderes findet.

Der Prompt dafür:

```markdown
In der App ist ein Fehler: [was passiert, Schritt für Schritt, und was stattdessen passieren sollte].
Schritt 1: Ergänze SPEC.md um eine Anforderung, die das Verhalten festlegt, mit dem Fall als Beispiel.
Schritt 2: Schreib einen Test, der den Fehler nachstellt, und zeig mir, dass er rot ist.
Noch nichts reparieren. Warte auf mein OK.
```

Die typischen Funde aus „Break the App“ und die Anforderung, die dahintersteckt:

| Was kaputtging | Die fehlende Regel |
| --- | --- |
| Leeres Feld abgeschickt, App zeigt Fehler oder stürzt ab | Jede Eingabe hat einen erlaubten Bereich, und was außerhalb liegt, wird abgelehnt |
| Sehr langer Text, Emojis, Sonderzeichen, `<script>` | Eingaben werden als Text behandelt, nie als Code, und haben eine Höchstlänge |
| Zweimal schnell geklickt, Eintrag doppelt | Eine Aktion wirkt einmal, auch bei Doppelklick |
| Seite neu geladen, alles weg | Was gespeichert heißt, überlebt einen Neustart |
| URL von Hand geändert, fremde Daten sichtbar | Jeder sieht nur, was ihm gehört, egal welche Adresse er eintippt |
| Passwort oder Schlüssel im Code gefunden | Geheimnisse liegen nie im Code und nie im Git, sondern in einer Datei, die Git ignoriert |

Die letzte Zeile ist die wichtigste. Prüft sie heute noch mit dem Prompt: „Such im ganzen Projekt und in der Git-Historie nach Passwörtern, Schlüsseln und Tokens und zeig mir jede Fundstelle.“ Ist etwas drin, holt eine Mentorin dazu. Ein Schlüssel, der einmal in Git war, gilt als verbrannt und muss ersetzt werden.
