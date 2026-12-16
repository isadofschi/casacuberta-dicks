# The Casacuberta–Dicks conjecture, in Lean 4

Lean 4 formalization of the main theorem of [SC26]:

> **Theorem.** Every admissible action of a finite group on a contractible 2-complex has a fixed point.

We keep the classification of finite simple groups as a hypothesis to avoid both vendoring the full AxiomMath/CFSG repository [AxiomMath] and patching it so that it builds with a more recent TauCeti revision than the one it pins.

The general case is proved in [`casacuberta-dicks`](casacuberta-dicks). It vendors the very recent formalization of Whitehead's asphericity conjecture by Bartholdi, Ionin, Kuzminskiy and Mikhailov [BIKM].

The directory [`casacuberta-dicks-compact`](casacuberta-dicks-compact) contains a formalization of the finite case. Most of [OS02, SC25, PSC25] is formalized, as well as other results needed by these papers. Parts of AxiomMath/CFSG [AxiomMath] are vendored.

The proofs build on [Mathlib](https://github.com/leanprover-community/mathlib4) and
[TauCeti](https://github.com/TauCetiProject/TauCeti).

Each directory has its own README, with instructions to build and check the result.

## Autoformalization

This is an autoformalization. It was directed by Iván Sadofschi Costa and written by Claude
(Anthropic), models Claude Opus 5.5, Claude Sonnet 5.5 and Claude Fable 5.2.

## License

Released under the Apache 2.0 license, see `LICENSE`. The vendored code is also under Apache 2.0 and keeps its own license files.

## References

- [SC26] I. Sadofschi Costa, *The Casacuberta–Dicks conjecture*, arXiv:2612.25001.
- [SC25] I. Sadofschi Costa, *Group actions on contractible 2-complexes I*, Invent. Math. **242**
  (2025), 531–562, arXiv:2102.11458.
- [PSC25] K. I. Piterman, I. Sadofschi Costa, *Group actions on contractible 2-complexes II*,
  Invent. Math. **242** (2025), 563–570, arXiv:2102.11459.
- [OS02] B. Oliver, Y. Segev, *Fixed point free actions on Z-acyclic 2-complexes*, Acta Math.
  **189** (2002), 203–285.
- [BIKM] L. Bartholdi, V. Ionin, A. Kuzminskiy, R. Mikhailov, *On the Whitehead asphericity
  conjecture*, arXiv:2612.22493.
- [AxiomMath] AxiomMath, *Classification of finite simple groups in Lean*, Lean 4 source code, 2026,
  https://github.com/AxiomMath/CFSG.
