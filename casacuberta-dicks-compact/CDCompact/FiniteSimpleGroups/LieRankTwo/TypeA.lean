/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.Transport
import CDCompact.FiniteSimpleGroups.LieRankTwo.SpecialLinear
import TauCeti.GroupTheory.SpecificGroups.CFSG.BasicProperties.TypeA

/-!
# `lieRankTwoDataA`: parabolic data for `PSL_{r+1}(q)`, `r ≥ 2`

TauCeti identifies the carrier of `A_r(q)` with `PSL_{r+1}(𝔽_q)`
(`TypeALieIndex.projectiveSpecialLinearEquivGroup`; the carrier of the valid index is
definitionally the type-`A` one). We transport `LieRankTwo.specialLinearRankTwoData` (on the
coordinates `0, 1, 2`, which exist since `r ≥ 2`) along `SL_{r+1}(𝔽_q) ↠ PSL_{r+1}(𝔽_q) ≃ carrier`.
-/

open TauCeti Matrix

namespace CDCompact

/-- The carrier of `A_r(q)`, `r ≥ 2`, has `RankTwoParabolicData`. -/
theorem rankTwoParabolicData_A {r : ℕ} {q : PrimePower} (hv : (LieTypeIndex.A r q).Valid)
    (hr : r ≠ 1) : Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  have h1 : 1 ≤ r :=
    ((LieTypeIndex.inStandardRange_iff _).mp ((LieTypeIndex.valid_iff _).mp hv).1).1
  have hn : 2 < (TypeALieIndex.ofA r q hv).1.rank + 1 := by
    simp [ValidLieTypeIndex.rank, ValidLieTypeIndex.dynkinType]
    omega
  let a : Fin ((TypeALieIndex.ofA r q hv).1.rank + 1) := ⟨0, by omega⟩
  let b : Fin ((TypeALieIndex.ofA r q hv).1.rank + 1) := ⟨1, by omega⟩
  let c : Fin ((TypeALieIndex.ofA r q hv).1.rank + 1) := ⟨2, hn⟩
  let D := LieRankTwo.specialLinearRankTwoData
    (K := GaloisField (TypeALieIndex.ofA r q hv).1.characteristic
      (TypeALieIndex.ofA r q hv).1.fieldExponent) a b c
    (Fin.ne_of_val_ne (by simp [a, b])) (Fin.ne_of_val_ne (by simp [a, c]))
    (Fin.ne_of_val_ne (by simp [b, c]))
  let e := TypeALieIndex.projectiveSpecialLinearEquivGroup r q hv
  let f := e.toMonoidHom.comp (QuotientGroup.mk' (Subgroup.center _))
  have hf : Function.Surjective f := e.surjective.comp (QuotientGroup.mk'_surjective _)
  exact ⟨D.map f hf⟩

/-- **`lieRankTwoDataA`**: every `A_r(q)`, `r ≥ 2`, carries `RankTwoParabolicData`. -/
theorem lieRankTwoDataA :
    ∀ d : ValidLieTypeIndex, (match d.1 with | .A _ _ => True | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hA hd
  cases i <;> first | exact hA.elim | exact rankTwoParabolicData_A hv hd

end CDCompact
