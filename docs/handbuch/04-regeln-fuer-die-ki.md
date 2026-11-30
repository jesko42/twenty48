# 04 Schritt 2: Regeln für die KI

Jedes KI-Coding-Tool liest beim Start eine Datei mit Regeln aus eurem Projektordner. Was darin steht, gilt für jeden Prompt, ohne dass ihr es wiederholt. Die Datei heißt je nach Tool anders, der Inhalt ist derselbe:

| Tool | Dateiname |
| --- | --- |
| Claude Code | `CLAUDE.md` |
| Cursor | `.cursorrules` oder `.cursor/rules/` |
| GitHub Copilot | `.github/copilot-instructions.md` |
| Gemini CLI | `GEMINI.md` |
| Codex, Windsurf und andere | `AGENTS.md` |

Im Zweifel legt ihr `AGENTS.md` an, das lesen inzwischen die meisten Tools. Die Regeln sind kurz, konkret und begründet. Eine Regel ohne Begründung wird von der KI genauso ignoriert wie von einem Menschen.

Diese acht Regeln reichen für das Wochenende:

1. **Die Spec ist die Wahrheit.** Keine Funktion ohne Anforderung in `SPEC.md`. Neue Idee: zuerst Spec ändern, dann Code. Grund: Sonst baut die KI, was sie vermutet, nicht, was ihr wollt.
2. **Erst der Test, dann der Code.** Für jede Anforderung ein Test. Zeig mir den Test rot, bevor du implementierst. Grund: Ein Test, der nie rot war, beweist nichts.
3. **Tests werden nie gelöscht oder abgeschwächt,** um grün zu werden. Wenn ein Test falsch wirkt, prüfe die Spec und frag mich. Grund: Das ist der häufigste Trick, mit dem KI-Code „fertig“ aussieht und es nicht ist.
4. **Kleine Schritte.** Eine Anforderung pro Durchgang. Grund: Kleine Änderungen kann ich verstehen und zurücknehmen, große nicht.
5. **Nach jedem grünen Schritt ein Commit** mit einer Nachricht, die sagt, was und warum. Grund: Git ist unsere Zeitmaschine, sie funktioniert nur mit Commits.
6. **Frag nach, statt zu raten,** wenn die Spec eine Frage nicht beantwortet. Grund: Eine Rückfrage kostet eine Minute, ein falsch gebautes Feature eine Stunde.
7. **Keine neuen Abhängigkeiten** (Bibliotheken, Dienste, Pakete) ohne Nachfrage. Grund: Jede Abhängigkeit ist etwas, das am Sonntag ohne Internet nicht geht.
8. **Erklär mir, was du geändert hast,** in drei Sätzen, bevor du weitermachst. Grund: Am Sonntag müsst ihr eure App erklären, nicht die KI.

Die fertige Vorlage: [vorlagen/AGENTS.md](vorlagen/AGENTS.md). Kopiert sie in euren Projektordner, benennt sie passend zu eurem Tool, passt die Startbefehle an und startet das Tool neu. Dann testet ihr die Wirkung: Bittet die KI um ein neues Feature und schaut, ob sie von selbst mit der Spec anfängt. Wenn nicht, ist die Datei am falschen Ort oder das Tool hat sie nicht geladen.

So sieht die Regeldatei im Beispielprojekt aus: [CLAUDE.md](../../CLAUDE.md). Sie ist länger, weil sie auch den Aufbau des Projekts festlegt. Für euer Wochenende reichen die acht Regeln.
