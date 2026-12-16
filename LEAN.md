# Deterministic integer factorization · Lean supplement 1.2

16 December 2026 · [arturkorb3 (Artur Korb)](https://github.com/arturkorb3), project curator

[Download the Lean-only archive](https://arturkorb3.github.io/faktorisierung-1/packages/Lean-Preprints-1.2.zip) · [Open the collection](https://arturkorb3.github.io/faktorisierung-1/)

Each paper folder is independently verifiable. This supplement extends the scope described in the [four version 1.0 manuscripts](https://arturkorb3.github.io/faktorisierung-1/). The PDFs and their mathematical claims are unchanged. The checked declarations and their hypotheses are the reference for the scope of formal verification. The manuscripts are AI-assisted working drafts awaiting independent review.

## Which results have been checked?

| Preprint | Lean modules | Axiom checks | Strongest new conclusions |
|---|---:|---:|---|
| [I · Time and space](01-time-space/README.md) | 4 | 20 | First proper gcd, bound on updates and a simultaneous bounded multiple of the prime predecessors after a valid pass |
| [II · Smooth relation lattices](02-lattice/README.md) | 3 | 19 | Finite transfer from bounds on second moments and short paths to the integer kernel, plus the lower obstruction |
| [III · Rank certificates](03-codes/README.md) | 14 | 45 | Theorem 1 in both forms, refined charge, Lemma 6 arithmetic and the order certificate from valid lift records and a strict score excess |
| [IV · Radical covers](04-radical/README.md) | 5 | 21 | Common selection and transfer under matched traces, two-primary descent, and the spectral counting argument |

The 105 checked statements include supporting lemmas. They do not constitute a formal proof of every claim in the four papers. In particular, the simultaneous time-space theorem in I and the asymptotic height threshold in II are not yet certified. See [the GRH note](GRH.md) for the distinction between externally verified critical-line statements and the estimates still needed in these Lean developments.

## Reproduction

In any paper folder, run `python verify.py --full` using Python 3.10+ and the full Lean 4.37.0 toolchain. The option `--hash-only` checks the distributed files. The default `python verify.py` compiles the modules with Lean and audits the declared axioms. The full command also replays exported proof terms via leanchecker, leanchecker-paranoid, con-ron, con-leche and nanoda. Lean4lean is not among the successful checks. An exploratory direct read of an earlier compiled module reported an incompatible header.

Each folder includes a proof manifest with the manuscript URL and SHA-256, the precise types of the principal declarations, a report, a compressed Lean proof export with its dependencies, license notices for Lean, and a checksum list. No Mathlib build, external project files, or credentials are required once the specified toolchain is installed.

## Hinweise auf Deutsch

Die Beilage enthält die Beweisquellen und die transitive Abhängigkeitsmenge der geprüften Aussagen. Die Axiomlisten verwenden ausschließlich Teilmengen von `propext`, `Classical.choice` und `Quot.sound`. Die Voraussetzungen im jeweiligen Satztyp bleiben Teil der Aussage.

In I ist die gemeinsame Teilbarkeit nach einem erfolgreichen Durchlauf bewiesen. Noch fehlt insbesondere, dass alle benötigten Einzelzertifikate im angestrebten Budget erzeugt werden. Der Entwurf beansprucht die allgemeine Schranke ohne offene Zusatzvermutung. In II ist der mathematische Übergang von der extern nachgewiesenen Dirichlet-GRH zur Primzahlschranke von der Einbindung in diese formale Entwicklung zu unterscheiden. Auch die eigenen asymptotischen Schätzungen müssen formalisiert und unabhängig überprüft werden. Die [GRH-Notiz](GRH.md) erläutert den Stand.
