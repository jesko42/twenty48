# 09 Prompts, die funktionieren

Alle Prompts haben dasselbe Muster: Zuerst sagen, was die KI lesen soll. Dann einen Schritt verlangen, nicht das ganze Feature. Dann sagen, wo sie anhalten soll. Die KI arbeitet am besten, wenn sie oft kurz anhält und ihr hinschaut.

## Aus einer Idee eine Spec machen

```markdown
Ich will eine App, die [Idee in zwei Sätzen]. Stell mir zehn Fragen, deren Antworten du brauchst,
um das Verhalten genau festzulegen. Danach schreibst du aus meinen Antworten eine SPEC.md mit
nummerierten Anforderungen R1 bis R10 und je einer Beispieltabelle. Noch keinen Code.
```

## Die Regeldatei anlegen

```markdown
Leg eine Regeldatei für dieses Projekt an (Dateiname passend zu deinem Tool) mit den acht Regeln
aus dem Handbuch, Kapitel 04. Ergänze, wie man die App startet und die Tests ausführt.
Bestätige mir danach, dass du die Datei beim Start liest.
```

## Ein Feature, mit Test zuerst

```markdown
Lies SPEC.md und die Regeldatei. Wir setzen R4 um.
Schritt 1: Tests für R4 aus der Beispieltabelle. Ausführen, rot zeigen. Dann anhalten.
```

```markdown
OK. Implementiere R4, bis alle Tests grün sind. Zeig mir den Testlauf. Dann ein Commit.
```

## Ein Bug, mit Test zuerst

```markdown
Fehler: [Schritte, erwartetes Verhalten, tatsächliches Verhalten].
Ergänze die Spec um die fehlende Regel, schreib einen Test, der den Fehler nachstellt,
zeig ihn mir rot. Noch nicht reparieren.
```

## Review vor dem Pull Request

```markdown
Lies den Diff dieses Branches gegen main. Nenn mir die drei Stellen, an denen am ehesten etwas
kaputtgeht, und für jede einen Test, der das prüfen würde. Ändere noch nichts.
```

## Verstehen, was gebaut wurde

```markdown
Erklär mir in fünf Sätzen ohne Fachwörter, wie die App R4 umsetzt, und welche Datei ich öffnen
müsste, um das Verhalten zu ändern.
```

## Wenn die KI sich verrennt

```markdown
Stopp. Verwirf alle Änderungen seit dem letzten Commit. Dann erklär mir in drei Sätzen, was
schiefgelaufen ist, bevor wir es noch einmal in kleineren Schritten versuchen.
```

Zwei Sätze, die ihr euch merken solltet, weil sie fast jedes Problem lösen: „Zeig mir erst, dann ändere.“ Und: „Kleiner.“
