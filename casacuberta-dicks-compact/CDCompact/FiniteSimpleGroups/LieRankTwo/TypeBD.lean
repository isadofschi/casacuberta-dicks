/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.LieRankTwo.Orthogonal
import CDCompact.FiniteSimpleGroups.LieRankTwo.Symplectic
import CDCompact.FiniteSimpleGroups.LieRankTwo.Transport
import CFSG.ClassicalGroups.Orthogonal.Simple
import CFSG.ClassicalGroups.Symplectic.Simple
import CFSG.RankThree.PartTwo.Census.Carrier.SpinBOdd
import CFSG.RankThree.PartTwo.Census.Carrier.SpinBBridge
import CFSG.RankThree.PartTwo.Census.Carrier.SpinDOdd
import CFSG.RankThree.PartTwo.Census.Carrier.SpinTDOdd

/-!
# `lieRankTwoDataBDHigh`: parabolic data for `B_r(q)` (`r ≥ 3`), `D_r(q)`, `²D_r(q)`

AxiomMath/CFSG identifies the carriers (TauCeti spin Chevalley groups) with matrix groups:
* `B_r(q)`, `q` odd: `PΩ_{2r+1}(q) = StatedProj (StatedOmega (StatedQuadOdd r 𝔽_q))`
  (`SpinB.typeBGroupEquivStatedProj_odd`);
* `B_r(q)`, `q` even: `PSp_{2r}(q) = StatedProj (StatedSp r 𝔽_q)` (`SpinB.typeBGroupEquivStatedProj`);
* `D_r(q)`: `PΩ⁺_{2r}(q)` (`SpinD.typeDGroupEquivStatedProj_of_valid`);
* `²D_r(q)`: `PΩ⁻_{2r}(q)` for some anisotropic binary form `x² + bxy + cy²`
  (`SpinD.exists_typeTwistedDGroupEquivStatedProj_of_valid`).

Orthogonal cases: `StatedProj (StatedOmega Q₀) ≃ ProjElementary Q = Ω(Q)/(scalars)`
(Axiom `statedProjEquiv`, using `[O(Q), O(Q)] = elementaryGroup Q`), which is simple (Axiom
`isSimpleGroup_projElementary_quad*`), and `LieRankTwo.Orth.nonempty_rankTwoParabolicData` applies
to the coordinate frames `oddFrame` (`r ≥ 3` pairs), `plusFrame` (`r ≥ 4`), `minusFrame`
(`r - 1 ≥ 3` pairs).

Symplectic case: `StatedSp r K = GLSymplectic (Fin r) K ≃ GLSymplecticFin r K` (Axiom
`statedSp_eq_GLSymplectic`, TauCeti `mulEquivGLSymplectic`), scalars = centre (Axiom
`statedScalars_subgroupOf_statedSp`), simplicity from Axiom `isSimpleGroup_statedProj_statedSp`;
then `LieRankTwo.symplecticPreData` as for `C_r`.
-/

open TauCeti Matrix CFSG.Open CFSG.ClassicalGroups.Orthogonal CFSG.LieType.Universal.Spin
open CFSG.RankThree.PartTwo.Census.Carrier

namespace CDCompact

/-- `B_r(q)`, `q` odd, `r ≥ 3`. -/
theorem rankTwoParabolicData_B_odd {r : ℕ} {q : PrimePower} (hv : (LieTypeIndex.B r q).Valid)
    (hp : q.p ≠ 2) (hr : 3 ≤ r) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  have h2 : (2 : ↥(ValidLieTypeIndex.fixedField ⟨.B r q, hv⟩)) ≠ 0 :=
    SpinB.two_ne_zero_frobeniusFixedSubfield (A := ValidLieTypeIndex.Closure ⟨.B r q, hv⟩)
      (fun h => hp ((show ValidLieTypeIndex.characteristic ⟨.B r q, hv⟩ = q.p from
        LieTypeIndex.characteristic_B r q).symm.trans h))
      (ValidLieTypeIndex.fieldExponent ⟨.B r q, hv⟩)
  have := isSimpleGroup_projElementary_quadOdd h2 hr
  obtain ⟨D⟩ := LieRankTwo.Orth.nonempty_rankTwoParabolicData (LieRankTwo.Orth.oddFrame r _ h2) hr
  exact ⟨D.ofMulEquiv ((SpinB.typeBGroupEquivStatedProj_odd r q hv hp hr).trans
    (statedProjEquiv (coe_quadOdd r _) (commutator_orthogonalGroup_quadOdd h2 hr))).symm⟩

/-- `D_r(q)` (`r ≥ 4`). -/
theorem rankTwoParabolicData_D {r : ℕ} {q : PrimePower} (hv : (LieTypeIndex.D r q).Valid) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  have hr : 4 ≤ r := (LieTypeIndex.inStandardRange_iff _).mp ((LieTypeIndex.valid_iff _).mp hv).1
  have hr3 : 3 ≤ r := by omega
  have := isSimpleGroup_projElementary_quadPlus
    (K := ↥(ValidLieTypeIndex.fixedField ⟨.D r q, hv⟩)) hr3
  obtain ⟨D⟩ := LieRankTwo.Orth.nonempty_rankTwoParabolicData
    (LieRankTwo.Orth.plusFrame r ↥(ValidLieTypeIndex.fixedField ⟨.D r q, hv⟩)) hr3
  exact ⟨D.ofMulEquiv ((SpinD.typeDGroupEquivStatedProj_of_valid r q hv).trans
    (statedProjEquiv (coe_quadPlus r _) (commutator_orthogonalGroup_quadPlus hr3))).symm⟩

/-- `²D_r(q)` (`r ≥ 4`, relative rank `r - 1 ≥ 3`). -/
theorem rankTwoParabolicData_twistedD {r : ℕ} {q : PrimePower}
    (hv : (LieTypeIndex.twistedD r q).Valid) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  have hr : 4 ≤ r := (LieTypeIndex.inStandardRange_iff _).mp ((LieTypeIndex.valid_iff _).mp hv).1
  have : Finite ↥(ValidLieTypeIndex.fixedField ⟨.twistedD r q, hv⟩) :=
    Nat.finite_of_card_ne_zero (by
      rw [ValidLieTypeIndex.card_fixedField]
      exact (LieTypeIndex.fieldOrder_pos _).ne')
  obtain ⟨b, c, hirr, ⟨e⟩⟩ := SpinD.exists_typeTwistedDGroupEquivStatedProj_of_valid r q hv
  have := isSimpleGroup_projElementary_quadMinus hr hirr
  obtain ⟨D⟩ := LieRankTwo.Orth.nonempty_rankTwoParabolicData
    (LieRankTwo.Orth.minusFrame r _ hirr) (by omega)
  exact ⟨D.ofMulEquiv (e.trans
    (statedProjEquiv (coe_quadMinus r _ b c) (commutator_orthogonalGroup_quadMinus hr hirr))).symm⟩

/-- `B_r(q)`, `q` even, `r ≥ 3`: the carrier is `PSp_{2r}(q)`. -/
theorem rankTwoParabolicData_B_even {r : ℕ} {q : PrimePower} (hv : (LieTypeIndex.B r q).Valid)
    (hp : q.p = 2) (hr : 3 ≤ r) :
    Nonempty (RankTwoParabolicData (ValidLieTypeIndex.Group ⟨_, hv⟩)) := by
  let K := ↥(ValidLieTypeIndex.fixedField ⟨.B r q, hv⟩)
  have : Finite K := Nat.finite_of_card_ne_zero (by
    rw [ValidLieTypeIndex.card_fixedField]
    exact (LieTypeIndex.fieldOrder_pos _).ne')
  have hcard : 1 < Nat.card K := Finite.one_lt_card
  have : IsSimpleGroup (StatedProj (StatedSp r K)) :=
    CFSG.ClassicalGroups.Symplectic.isSimpleGroup_statedProj_statedSp K r (by omega) (by
      rcases (show 4 ≤ Nat.card K ∨ Nat.card K = 3 ∨ Nat.card K = 2 by omega) with h | h | h
      · exact Or.inl (Or.inr h)
      · exact Or.inr (Or.inl ⟨h, by omega⟩)
      · exact Or.inr (Or.inr ⟨h, hr⟩))
  have hm : 2 ≤ r := by omega
  let D := LieRankTwo.symplecticPreData K hm
  let eSp : GLSymplecticFin r K ≃* StatedSp r K :=
    (GLSymplecticFin.mulEquivGLSymplectic r K).trans
      (MulEquiv.subgroupCongr CFSG.ClassicalGroups.Symplectic.statedSp_eq_GLSymplectic.symm)
  let f := (QuotientGroup.mk' ((StatedScalars (Fin r ⊕ Fin r) K).subgroupOf (StatedSp r K))).comp
    eSp.toMonoidHom
  have hf : Function.Surjective f := (QuotientGroup.mk'_surjective _).comp eSp.surjective
  refine ⟨((D.map f hf).toData fun i h => ?_).ofMulEquiv
    (SpinB.typeBGroupEquivStatedProj r q hv hp hr).symm⟩
  let x := GLSymplecticFin.positiveLongRootTransvectionUnit (LieRankTwo.i0 hm) (1 : K)
  have hmem : f x ∈ (D.map f hf).U i ⊔ (D.map f hf).V i :=
    Subgroup.mem_sup_left (Subgroup.mem_map_of_mem f
      (LieRankTwo.positiveLong_mem_symplecticPreData_U hm i))
  rw [h] at hmem
  have hx := (QuotientGroup.eq_one_iff _).mp (Subgroup.mem_bot.mp hmem)
  rw [CFSG.ClassicalGroups.Symplectic.statedScalars_subgroupOf_statedSp, Subgroup.mem_comap]
    at hx
  apply LieRankTwo.positiveLong_not_mem_center (K := K) hm
  have hc : GLSymplecticFin.mulEquivGLSymplectic r K x ∈
      Subgroup.center (GLSymplectic (Fin r) K) := by
    convert hx using 1
    exact Subtype.ext rfl
  rw [Subgroup.mem_center_iff] at hc ⊢
  intro g
  apply (GLSymplecticFin.mulEquivGLSymplectic r K).injective
  rw [map_mul, map_mul]
  exact hc _

/-- **`lieRankTwoDataBDHigh`**: `B_r(q)` (`r ≥ 3`), `D_r(q)` and `²D_r(q)` carry
`RankTwoParabolicData`. -/
theorem lieRankTwoDataBDHigh :
    ∀ d : ValidLieTypeIndex,
      (match d.1 with | .B r _ => r ≠ 2 | .D _ _ | .twistedD _ _ => True | _ => False) →
      IsHigherRankIndex d → Nonempty (RankTwoParabolicData d.Group) := by
  rintro ⟨i, hv⟩ hBD _
  cases i with
  | B r q =>
    have hr2 : r ≠ 2 := hBD
    have hr : 2 ≤ r :=
      ((LieTypeIndex.inStandardRange_iff _).mp ((LieTypeIndex.valid_iff _).mp hv).1).1
    by_cases hp : q.p = 2
    · exact rankTwoParabolicData_B_even hv hp (by omega)
    · exact rankTwoParabolicData_B_odd hv hp (by omega)
  | D r q => exact rankTwoParabolicData_D hv
  | twistedD r q => exact rankTwoParabolicData_twistedD hv
  | _ => exact hBD.elim

end CDCompact
