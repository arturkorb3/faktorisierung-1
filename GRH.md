# Welche GRH-Nachweise sind für die vier Arbeiten verwendbar?

Stand 16. Dezember 2026. Diese Notiz unterscheidet den publizierten mathematischen Eingang von den in diesem Paket lokal nachgeprüften Beweisketten. Sie ist selbst keine zusätzliche Lean-Datei.

## 1. Was extern verifiziert wurde

[Andrew Sutherlands MIT-Prüfbericht zur Dirichlet-GRH](https://math.mit.edu/~drew/grh/) nennt unter anderem die Sätze `LFunction_eq_zero_re` und `LFunction_ne_zero_of_half_lt_re` für Dirichlet-Charaktere aller positiven Moduln. Das umfasst auch induzierte Charaktere. Die [kürzere Fassung](https://math.mit.edu/~drew/shortgrh/) wurde getrennt geprüft. Damit ist die Dirichlet-GRH für die Einordnung dieser Vorarbeiten ein extern formal belegter Satz.

Der [separate MIT-Bericht zur erweiterten Fassung](https://math.mit.edu/~drew/erh/) behandelt insbesondere die erweiterte Aussage für Dedekind-Zetafunktionen von Zahlkörpern. Der Bericht hält die erfolgreiche Prüfung der angegebenen formalen Aussagen und die Frage nach ihrer mathematischen Interpretation auseinander. Das Gleiche gilt für die in dieser Beilage formalisierten Sätze.

Diese externen Bibliotheken wurden hier weder neu gebaut noch in einen der vier lokalen Beweisexporte aufgenommen. Keiner der lokalen Endpunkte enthält eine als zusätzliches Axiom eingeführte GRH.

## 2. Die Übertragung auf die Primzahlsummen

Für II, (PS), und III, (11), benötigt man gleichmäßig für nichttriviale Dirichlet-Charaktere die Abschätzung
$$
 \left|\sum_{p\le x,\ p\ {\rm prim}}\chi(p)\right|
 \ll \sqrt{x}\,\ln^4(2qx),\qquad x\ge3 .
$$
Ein einschlägiger bestehender Lean-Satz ist [Cogentic.Window.nonprincipal_prime_count_from_critical_line](https://github.com/gldanoob/int-fac/blob/main/formal/cogentic/Cogentic/CharacterEstimate.lean). Er nimmt die Nullstellenaussage als Parameter und liefert in seiner Notation eine Schranke mit $K(1+\ln(3qB))^2\sqrt{x}$ für $2\le x\le B$. Setzt man $B=x$, dann gilt für $q\ge1$ und $x\ge3$ mit $u=\ln(2qx)>1$ die elementare Ungleichung $1+\ln(3qx)=u+1+\ln(3/2)\le3u$. Somit genügt die Konstante $9K$ vor $u^4$. Bei einer formalen Übernahme sind insbesondere die Definition der endlichen Primzahlsumme, die Betragsnotation, die numerischen Konstanten und der Bereich der Variablen abzugleichen.

Der [kombinierte Build des int-fac-Projekts](https://github.com/gldanoob/int-fac/blob/main/research/cogentic-worst-case-verification.md#combined-build-with-the-readable-grh-proof) dokumentiert Lean 4.35.0 und eine feste Mathlib-Revision. Die [Anwendung auf den importierten Nullstellensatz](https://github.com/gldanoob/int-fac/blob/main/formal/cogentic/CogenticWithGRH.lean) enthält auch einen Faktorisierungssatz. Dessen Existenz ist kein Ersatz für die konkrete Konstruktion und den gleichzeitigen Speichernachweis von Paper I. Das vorliegende lokale Paket verwendet Lean 4.37.0 mit Std und hat keine Mathlib-Abhängigkeit. Für die spätere Integration ist eine gemeinsame, festgelegte Lean- und Mathlib-Version erforderlich.

## 3. Warum die Fassungen in Paper IV getrennt zu behandeln sind

**Hypothese D.** Gleichung (4) enthält den Fehlerterm $C_0\sqrt X\log(2X)\log(2qX)$. Die externe [Aussage Cogentic.uniform_character_psi](https://github.com/gldanoob/int-fac/blob/main/formal/cogentic/CogenticWithGRH.lean) hat stattdessen einen Faktor $(1+\log(3qX))^2$. Bei sehr großem $q$ gibt es daraus allein keine uniforme Folgerung auf das kleinere Produkt. Der mathematische Weg für die ursprüngliche Fassung ist [Lagarias und Soundararajan, Lemma 5.3, (5.4) und (5.5)](https://arxiv.org/pdf/1102.4911#page=21) bei Frequenz null. In einer Lean-Umsetzung kann man auch die tatsächlich benötigten Anwendungen mit der größeren Schranke neu beweisen. Bei $X=L^2H^8$ aus §6.1 und $q\le LN$ sind die Logarithmen $O(H)$. Das Verhältnis der größeren Fehlerschranke zum Hauptterm $X/(8\varphi(L))$ ist dann immer noch $O(H^{-2})$. Bei $X=n^{10}$ und $q\le N$ ist das Verhältnis $O(n^{-3})$. Die Übergänge von der gewichteten Summe zu Primzahlen sowie zu den betreffenden Charakteren sind ebenfalls zu formalisieren.

**Hypothese C.** Hier geht es um die explizite Chebotarev-Schranke mit den Konstanten aus Gleichung (3). Der einschlägige externe mathematische Eingang ist [Bach und Sorenson, Theorem 5.1](https://doi.org/10.1090/S0025-5718-96-00763-6). Aus einer verifizierten Nullstellenlage folgt noch keine lokal geschlossene Lean-Beweiskette für genau diese Diskriminanten-, Grad- und Primzahlschranke. Es sind der passende Zahlkörpersatz, die explizite Chebotarev-Ableitung und die Übertragung auf die konstruierten Körper nachzuweisen.

## 4. Konsequenz für die Publikationsangabe

Die bereits formal belegte Dirichlet-GRH sollte als solcher Eingang benannt werden. Die Hypothesen (PS), (11), C und D beschreiben die konkret verwendeten analytischen Schnittstellen. Die analytischen Folgerungen und deren Anwendungen sind in dieser Edition weiterhin außerhalb der eigenen Lean-Exporte. Paper III, Theorem 1, und die Rangaussage (10) benötigen keine davon. Paper I hat eine andere, klassische analytische Beweisroute.
