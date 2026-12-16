# The Casacuberta–Dicks conjecture, in Lean 4

This project is a Lean 4 formalization of the main theorem of [SC26]:

> **Theorem.** Every admissible action of a finite group on a contractible CW complex of dimension at most 2 has a fixed point.

The complex may have infinitely many cells. The theorem is `CasacubertaDicks.casacubertaDicks`
(`CasacubertaDicks/Main.lean`).
Its only hypothesis is the classification of finite simple groups, which enters as an argument `hCFSG : TauCeti.ClassificationStatement.{0}`.
We keep it as a hypothesis to avoid both vendoring the full AxiomMath/CFSG repository and patching it so that it builds with a more recent TauCeti revision than the one it pins. 

## The ingredients

There are three ingredients:

1. **The finite case** [SC25, PSC25], which uses the theorem of Oliver and Segev [OS02]. It is formalized
   in the companion project `../casacuberta-dicks-compact` (package `CDCompact`); this is where the classification is used.
2. **Whitehead's asphericity conjecture** for subcomplexes of contractible 2-complexes
   [BIKM, Corollary B]. Its formalization, by the authors of [BIKM], is vendored in
   `vendor/whitehead-conjecture`. Only finite connected subcomplexes are needed here.
3. **A tower argument**, after Howie [Howie], formalized in this project.

## References

- [BIKM] L. Bartholdi, V. Ionin, A. Kuzminskiy, R. Mikhailov, *On the Whitehead asphericity conjecture*, arXiv:2612.22493.
- [Howie] J. Howie, *On pairs of 2-complexes and systems of equations over groups*, J. Reine
  Angew. Math. **324** (1981), 165–174.
- [OS02] B. Oliver, Y. Segev, *Fixed point free actions on Z-acyclic 2-complexes*, Acta Math.
  **189** (2002), 203–285.
- [PSC25] K. I. Piterman, I. Sadofschi Costa, *Group actions on contractible 2-complexes II*,
  Invent. Math. **242** (2025), 563–570, arXiv:2102.11459.
- [SC25] I. Sadofschi Costa, *Group actions on contractible 2-complexes I*, Invent. Math. **242**
  (2025), 531–562, arXiv:2102.11458.
- [SC26] I. Sadofschi Costa, *The Casacuberta–Dicks conjecture*, arXiv:2612.25001.

## Checking the result

What has to be trusted is Lean's kernel, Mathlib, TauCeti and the statement in
`comparator/CasacubertaDicksChallenge.lean`. That file imports only Mathlib and TauCeti. It states
the theorem with `sorry` and copies verbatim the three definitions it uses: `IsAdmissibleAction`,
`DimLE` and `HasFixedPoint`. Neither the finite case nor Whitehead's conjecture is part of the
trusted statement.

- The cheap check compares the statement with the one proved in the project: same statement, same
  definitions (followed recursively), and only the axioms `propext`, `Classical.choice` and
  `Quot.sound`. It trusts the `.olean` files of the build and takes seconds:
  ```sh
  lake build CasacubertaDicksChallenge CasacubertaDicksSolution
  lake env lean --run ../casacuberta-dicks-compact/comparator/CheckStatements.lean
  ```
- [Comparator](https://github.com/leanprover/comparator) also replays every proof in the kernel,
  including those of the finite case. It needs far more memory than the build (over 16 GB) and a
  sandbox (bubblewrap):
  ```sh
  lake comparator --config comparator/comparator.json
  ```
- `scripts/Axioms.lean` prints the axioms of the main results; `scripts/Axioms.expected.txt` is its
  expected output.

## Building

The Lean version and the Mathlib and TauCeti commits are those of the compact project, which shares
its package directory with this one. Build from the two sibling directories as they are in this
repository, after fetching the caches as described in `../casacuberta-dicks-compact/README.md`
(never compile Mathlib or TauCeti from source):

```sh
lake build CasacubertaDicks
lake env lean scripts/Axioms.lean      # compare with scripts/Axioms.expected.txt
```

The first build compiles the finite case, including its vendored certificate modules, which is slow.
Build those first, from the compact project's directory.

## Credits and license

This is an autoformalization. It was directed by Iván Sadofschi Costa and written by Claude
(Anthropic), models Claude Opus 5.5, Claude Sonnet 5.5 and Claude Fable 5.2.

Released under the Apache 2.0 license, see `LICENSE`. The formalization of Whitehead's conjecture in
`vendor/whitehead-conjecture` is the work of the authors of [BIKM], also under Apache 2.0; its `LICENSE`
and `NOTICE` are kept, and `UPSTREAM.md` there records the commit and the changes.
