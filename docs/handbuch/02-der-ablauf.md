# 02 Der Ablauf

Fünf Schritte, immer in dieser Reihenfolge, für jedes Feature und für jeden Bug. Der Kreis schließt sich: Nach dem Pull Request kommt die nächste Anforderung, und es geht wieder bei der Spec los.

![Der Ablauf in fünf Schritten](figures/ablauf.svg)

Der rote Pfeil „Test bleibt rot“ ist der Normalfall, kein Fehler. Die KI braucht oft zwei oder drei Anläufe. Wichtig ist nur, dass dabei nie der Test angepasst wird, sondern der Code.

## Wie viel Zeit das kostet

| Schritt | Beim ersten Mal | Danach pro Feature |
| --- | --- | --- |
| Spec schreiben | 30 Minuten für die ganze App | 5 Minuten für eine Anforderung |
| Regeldatei anlegen | 10 Minuten, einmalig | 0 |
| Test rot sehen | 10 Minuten | 5 Minuten |
| Code grün sehen | 10 Minuten | 5 bis 20 Minuten |
| Commit, Gate, Pull Request | 10 Minuten | 5 Minuten |

Ein Feature kostet mit dieser Methode also etwa 20 bis 40 Minuten. Ohne Methode kostet es 5 Minuten, und die Reparatur am nächsten Tag kostet zwei Stunden.

## Der Plan fürs Wochenende

| Wann | Was ihr tut |
| --- | --- |
| Freitag, Build Session I | Vibe Coding, erste App, Spaß haben. Ein Commit am Ende, egal in welchem Zustand. |
| Samstag, Break the App | Fehlerliste sammeln. Noch nichts reparieren. |
| Samstag, 13:30 | Der Vortrag. Danach habt ihr drei Dateien für euer Projekt. |
| Samstag, Build Session II | Spec für die eigene App, Regeldatei, erster Test rot und grün. Die Fehler vom Vormittag mit Kapitel 08 reparieren. |
| Samstag, Build Session III | Neue Features, jedes mit Spec, Test, Commit. |
| Sonntag, Quality Check | Gate-Checkliste mit einer Mentorin, Tests vorführen, Präsentation vorbereiten. |
| Sonntag, Präsentation | Was die App kann, und der Beweis: Spec, Tests, Git-Log. |
