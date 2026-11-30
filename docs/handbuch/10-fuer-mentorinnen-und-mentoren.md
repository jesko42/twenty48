# 10 Für Mentorinnen und Mentoren

Ein Team ist auf Kurs, wenn drei Dateien existieren und benutzt werden: eine Spec, die seit dem Morgen gewachsen ist, eine Regeldatei, die die KI tatsächlich lädt, und ein Testordner mit mindestens einem Test, der schon einmal rot war. Alles andere, Code-Qualität, Architektur, Sprache, ist am Wochenende zweitrangig.

Fragen, die mehr bringen als Antworten:

- „Zeig mir die Anforderung in der Spec, die ihr gerade baut.“ Gibt es keine, ist das der nächste Schritt, nicht der Code.
- „War der Test rot, bevor ihr den Code hattet?“ Ein Nein ist kein Vorwurf, aber ein Anlass, es beim nächsten Feature zu zeigen.
- „Wann war euer letzter Commit?“ Länger als eine Stunde her: jetzt committen, egal in welchem Zustand, auf einem Branch.
- „Erklär mir in drei Sätzen, was die KI zuletzt geändert hat.“ Geht das nicht, hat die KI zu viel auf einmal gemacht. Nächster Schritt kleiner.
- „Was passiert, wenn ich hier nichts eintrage und auf Senden drücke?“ Die Antwort gehört in die Spec, dann in einen Test.

Typische Lagen und was hilft:

| Lage | Was hilft |
| --- | --- |
| Die KI hat das halbe Projekt umgebaut, nichts geht mehr | `git checkout -- .` zum letzten Commit, dann dasselbe Feature in drei kleineren Prompts |
| Das Team tippt immer denselben Prompt mit denselben Erklärungen | Die Erklärungen gehören in die Regeldatei |
| Die Tests sind grün, aber die App ist kaputt | Die Tests prüfen das Falsche. Spec-Beispiel nehmen, als Test nachstellen, rot sehen |
| Die KI hat Tests gelöscht oder auskommentiert | Laut vorlesen lassen, Regel 3 zeigen, `git checkout` auf die Testdatei |
| Das Team will ein viel zu großes Feature | Als Anforderung in die Spec schreiben, mit „nach dem Wochenende“ markieren, dann das kleinste Teilstück bauen |
| Streit im Team, was die App tun soll | In die Spec schreiben lassen, beide Varianten als Tabelle. Meist löst sich der Streit beim Aufschreiben |

Quality Check am Sonntag, 10:00 bis 11:15: Jedes Team geht mit einer Mentorin die Gate-Checkliste aus Kapitel 07 durch, Punkt für Punkt, und führt die Tests einmal vor. Der Bogen dafür: [vorlagen/QUALITY-CHECK-BOGEN.md](vorlagen/QUALITY-CHECK-BOGEN.md). Was rot bleibt, ist kein Scheitern, sondern gehört in die Präsentation unter „das würden wir als Nächstes tun“. Teams, die das sagen können, haben am meisten gelernt.
