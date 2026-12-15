/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ru.RuGen

/-!
# A four-subgroup family for `Ru` ([AS])

`Ru = ⟨Ru.a, Ru.b⟩ ≤ Perm (Fin 4060)`: TauCeti's permutation model of the Rudvalis group on the
`4060` cosets of `²F₄(2)` (`TauCeti.Sporadic.Ru`, onto which the presented carrier maps by
`exists_surjective_Ru`, in `TauCeti.GroupTheory.SpecificGroups.Sporadic.Rudvalis.Presentation`).

Construction from `A₈`: four conjugates `K i = g i K1 (g i)⁻¹` of a subgroup
`K1 ≅ A₈` (orbits `280 + 420 + 840 + 2520`) form a `FourSubgroupData Ru`:
* `K1 ≅ A₈`: `K1 = ψ.range = ⟨A0, …, A5⟩`, where the `A k` are words (at most `22` letters) in
  an involution `u` and an element `v` of order `4` of `Ru`, and satisfy the relators `a_k³`,
  `(a_i a_j)²` of Carmichael's presentation of `A₈` (AxiomMath `isPresentation_carmichael 6`,
  vendored); `A₈` is simple, so its nontrivial image `K1` is isomorphic to it
  (`Perm.nonempty_mulEquiv_range_of_isSimpleGroup`), of order `20160`, with no witness-free simple quotient;
* `K1` preserves its `280`-point orbit `O`, and `Ru.a` moves `g i O`, so `K i ≠ ⊤`;
* elements of order `3` of the triple intersections (each `C₃`) generate `Ru.a` and `Ru.b`.

**Remark.** The family consists of four conjugates of a subgroup `A₈` of `Ru`, not of the point
stabilizers of [AS, (6.10)]; only the `FourSubgroupData` conditions matter for Theorem A.

Permutations are tables packed into one natural number (`look`, `12`-bit fields), as in
`Fi22/Fi22Four.lean`. No evaluated word has more than `31` letters: TauCeti's generators are
evaluated only in `Ga = Ru.a` and `Gb = Ru.b`; `u, v` (`14` and `18` letters) are the tables
`U, V`; the `A k` are checked as words in `U, V`; the conjugators longer than `30` letters go
through prefix tables `W k`; each Carmichael relator is checked in its own theorem; and the words
for `Ga, Gb` in the `h k` are cut into chunks of `30` letters ending in prefix tables `PGa k`.
Data: the shortest words in the `A k` were found by a breadth-first search of all of `A₈` on the
`280`-point orbit, and the words for `Ru.a, Ru.b` in the `h k` by `PreImagesRepresentative`
(GAP). All checks are `decide +kernel`. Kernel memory accumulates over a module (the whole
family in one module
exceeds `15` GB), so the proof is split into `Ru/RuTables.lean` (tables and word checks),
`Ru/RuRels.lean` (Carmichael relators), `Ru/RuK1.lean` (`K1 ≅ A₈`, the `K i`), `Ru/RuGen.lean`
(generation certificate) and this module.

## References

* [AS] M. Aschbacher, Y. Segev, *A fixed point theorem for groups acting on finite 2-dimensional
  acyclic simplicial complexes*, Proc. London Math. Soc. (3) 67 (1993), §6.
-/

namespace CDCompact.Ru4060

open TauCeti TauCeti.Sporadic

/-- **The triple intersections generate `Ru`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hPle : Ru ≤ Sp := by
    rw [Ru_def, Subgroup.closure_le]
    rintro _ (rfl | rfl)
    · rw [SetLike.mem_coe, ← Ga_eq]
      exact Ga_Sp
    · rw [SetLike.mem_coe, ← Gb_eq]
      exact Gb_Sp
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hPle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`Ru` carries a four-subgroup family** ([AS]): four conjugates of an `A₈`
(orbits `280 + 420 + 840 + 2520` on `4060` points), not [AS, (6.10)]'s point stabilizers. -/
noncomputable def fourSubgroupData : FourSubgroupData Ru where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.Ru4060
