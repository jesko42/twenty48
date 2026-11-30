# 05 Schritt 3: Tests zuerst

Ein Test ist ein Beispiel aus eurer Spec, das der Computer selbst durchspielt: Ausgangslage herstellen, Aktion ausführen, Ergebnis vergleichen. Stimmt es, ist der Test grün. Stimmt es nicht, rot. Hundert Tests laufen in Sekunden, und sie werden nie müde. Das ist der Unterschied zwischen „ich hab's probiert, es ging“ und „es geht“.

Ihr schreibt die Tests nicht selbst, das macht die KI. Ihr bestimmt die Reihenfolge, und die ist entscheidend:

1. Die KI schreibt den Test für die Anforderung. Noch keinen Code.
2. Der Test läuft und ist **rot**. Ihr schaut hin: Steht im Test wirklich das Beispiel aus der Spec?
3. Erst jetzt schreibt die KI den Code.
4. Der Test läuft und ist **grün**. Alle anderen Tests sind auch noch grün.
5. Commit.

Warum rot so wichtig ist: Ein Test, der sofort grün ist, prüft vielleicht gar nichts. Vielleicht testet er das Falsche, vielleicht ist er leer, vielleicht hat die KI den Code schon mitgeschrieben. Rot beweist, dass der Test die Anforderung wirklich einfordert. Grün danach beweist, dass der Code sie erfüllt. Beides zusammen ist der Beleg, den ihr am Sonntag zeigen könnt.

Der Prompt dafür, zum Kopieren:

```markdown
Lies SPEC.md. Wir setzen R4 um.
Schreib zuerst die Tests für R4, mit den Beispielen aus der Tabelle in der Spec.
Führ die Tests aus und zeig mir, dass sie rot sind.
Implementiere noch nichts. Warte auf mein OK.
```

Dann lest ihr den Test. Ihr müsst die Sprache nicht können, ihr sucht nur die Zahlen und Wörter aus eurer Spec-Tabelle. Sind sie da, kommt das OK:

```markdown
OK. Implementiere R4, bis die Tests grün sind. Alle anderen Tests müssen grün bleiben.
Zeig mir das Ergebnis des Testlaufs, dann commit.
```

Im Beispielprojekt sieht der Test zu R3 genau so aus wie die Spec-Tabelle, nur in Codeform: [tests/test_row.cpp](../../tests/test_row.cpp). Jede Zeile der Tabelle ist eine Zeile im Test, und der Test trägt die Nummer R3 im Namen. Wenn er rot wird, wisst ihr sofort, welche Regel verletzt ist.

Was ihr testen solltet, wenn die Zeit knapp ist: die Regeln, bei denen ein Fehler am meisten weh tut. Bei einem Spiel die Punkte, bei einer Liste das Speichern, bei einem Chat das Senden. Drei gute Tests sind mehr wert als dreißig, die niemand versteht.
