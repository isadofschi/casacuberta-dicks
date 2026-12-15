/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Degree.NonSurjective.TZB
import CDCompact.CD.Lie.CentralizerU
import CDCompact.CD.Representations.SuitableRepA
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [SC25, Props. 10.1–10.3] at `UL m`: from a suitable representation to hypothesis (D)

Instantiation of `BrownData.exists_insertions_not_surjective` (`CD/Degree/NonSurjective/TZA.lean`, `CD/Degree/NonSurjective/TZB.lean`) at
`𝔾 = UL m`, `ρL = toUL ρ`, with the conditions on `a = A`, `c = C` supplied by
`SuitableRep ρ (D.Gv v₁) (D.Ge η₀) (D.Ge η₁) A C` ([SC25, Prop. 7.10] (ii)–(v)).

* `CDCompact.TZ.exists_insertions_not_surjective_UL`: general tree shape (`Desc`);
* `CDCompact.TZ.exists_insertions_S1_two`: (S1), `t = 2` (`PSL₂(2ⁿ)`);
* `CDCompact.TZ.exists_insertions_S1_three`: (S1), `t = 3` (`3ⁿ`, `19 mod 24`, `Sz`);
* `CDCompact.TZ.exists_insertions_S2`: (S2), `11 mod 24`.

Dimension hypothesis (`hdim`): `SX` is the set of edges of the OS graph `X` (it must contain every
tree edge and `η̃`), and `∑_{e ∈ SX} dim C(ρ G_e) − ∑_v dim C(ρ G_v) + dim C(ρ G_{v₀}) = m²`
(the moduli of `X` alone has `dim M_X − dim ℋ = dim U(m)`).

## Source

[SC25, Props. 10.1–10.3] at `U(m)`, with the matrices of [SC25, Prop. 7.10].
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.TZ

noncomputable section

open Module BrownData

variable {G : Type} [Group G] {m : ℕ}

theorem mem_centralizer_toUL (ρ : G →* U m) (L : Subgroup G) (x : UL m) :
    x ∈ Subgroup.centralizer (toUL ρ '' (L : Set G)) ↔
      ∀ g ∈ L, Commute ((ULEquiv m).symm x) (ρ g) := by
  rw [show toUL ρ = BrownData.transport (ULEquiv m) ρ from rfl,
    BrownData.mem_centralizer_image_iff, Subgroup.mem_centralizer_image_iff]

theorem repComm_eq_commutantOn (ρ : G →* U m) (L : Subgroup G) :
    repComm ρ L = commutantOn ρ L := by
  ext X
  rw [mem_commutantOn]
  show (∀ g ∈ repImg ρ L, Commute X g) ↔ _
  constructor
  · intro h g hg; exact h _ ⟨g, hg, rfl⟩
  · rintro h _ ⟨g, hg, rfl⟩; exact h g hg

variable {D : BrownData.{0, 0, 0} G} [Fintype D.E] [Fintype D.V]

/-- **[SC25, Props. 10.1–10.3] at `UL m`, general tree shape.** -/
theorem exists_insertions_not_surjective_UL [Finite G] (ρ : G →* U m) {v₁ : D.V}
    {η₀ η₁ ηx : D.E} {SX : Finset D.E} {A C : U m}
    (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root) (hs1 : D.src η₁ = v₁)
    (hη : ∀ v, D.par v ≠ some ηx) (hsrc : D.Desc η₁ (D.src ηx))
    (htgt : D.tgt ηx = D.root ∨ D.Desc η₁ (D.tgt ηx))
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : ηx ∈ SX)
    (hS : SuitableRep ρ (D.Gv v₁) (D.Ge η₀) (D.Ge η₁) A C)
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η) ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η τ) := by
  refine BrownData.exists_insertions_not_surjective (I := ULI m) (a := ULEquiv m A)
    (c := ULEquiv m C) h0 hs0 hs1 hη hsrc htgt hT hηt ?_ ?_ ?_ ?_ ?_
  · intro x hx
    have hx' : ∀ g ∈ D.Ge η₀, Commute ((ULEquiv m).symm x) (ρ g) :=
      (mem_centralizer_toUL ρ _ x).1 hx
    refine (mem_centralizer_toUL ρ _ _).2 fun h hh => ?_
    have : (ULEquiv m).symm ((ULEquiv m A)⁻¹ * x * ULEquiv m A) =
        A⁻¹ * (ULEquiv m).symm x * A := by simp
    rw [this]
    exact hS.conj_mem _ hx' h hh
  · exact (mem_centralizer_toUL ρ _ _).2 fun h hh => by simpa using hS.C_comm h hh
  · intro y hy
    have hy' := (mem_centralizer_toUL ρ _ y).1 hy
    have h2 := congrArg (ULEquiv m) (hS.AC_comm _ hy').eq
    simp only [map_mul, MulEquiv.apply_symm_apply] at h2
    simpa [mul_assoc] using h2.symm
  · rw [dimCent_UL_eq_finrank_commutantOn, dimCent_UL_eq_finrank_commutantOn,
      ← repComm_eq_commutantOn, ← repComm_eq_commutantOn]
    exact hS.dim_lt
  · rw [finrank_ULModel]; exact_mod_cast hdim

/-- **(S1), `t = 2`** (`PSL₂(2ⁿ)`): `v₀ →η₀ v₁ →η₁ v₂`, `η̃ : v₂ → g v₀`. -/
theorem exists_insertions_S1_two [Finite G] (ρ : G →* U m) {v₁ v₂ : D.V}
    {η₀ η₁ ηx : D.E} {SX : Finset D.E} {A C : U m}
    (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root)
    (h1 : D.par v₂ = some η₁) (hs1 : D.src η₁ = v₁)
    (hη : ∀ v, D.par v ≠ some ηx) (hsrc : D.src ηx = v₂) (htgt : D.tgt ηx = D.root)
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : ηx ∈ SX)
    (hS : SuitableRep ρ (D.Gv v₁) (D.Ge η₀) (D.Ge η₁) A C)
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η) ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η τ) :=
  exists_insertions_not_surjective_UL ρ h0 hs0 hs1 hη (by rw [hsrc]; exact Desc.base h1)
    (Or.inl htgt) hT hηt hS hdim

/-- **(S1), `t = 3`** (`3ⁿ`, `19 mod 24`, `Sz`): `v₀ →η₀ v₁ →η₁ v₂ →η₂ v₃`,
`η̃ : v₃ → g v₀`. -/
theorem exists_insertions_S1_three [Finite G] (ρ : G →* U m) {v₁ v₂ v₃ : D.V}
    {η₀ η₁ η₂ ηx : D.E} {SX : Finset D.E} {A C : U m}
    (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root)
    (h1 : D.par v₂ = some η₁) (hs1 : D.src η₁ = v₁)
    (h2 : D.par v₃ = some η₂) (hs2 : D.src η₂ = v₂)
    (hη : ∀ v, D.par v ≠ some ηx) (hsrc : D.src ηx = v₃) (htgt : D.tgt ηx = D.root)
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : ηx ∈ SX)
    (hS : SuitableRep ρ (D.Gv v₁) (D.Ge η₀) (D.Ge η₁) A C)
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η) ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η τ) :=
  exists_insertions_not_surjective_UL ρ h0 hs0 hs1 hη
    (by rw [hsrc]; exact Desc.step h2 (by rw [hs2]; exact Desc.base h1))
    (Or.inl htgt) hT hηt hS hdim

/-- **(S2)** (`q ≡ 11 mod 24`): `v₀ →η₀ v₁ →η₁ v₂ →η₂ v₃`, `η̃ : v₃ → g v₂`. -/
theorem exists_insertions_S2 [Finite G] (ρ : G →* U m) {v₁ v₂ v₃ : D.V}
    {η₀ η₁ η₂ ηx : D.E} {SX : Finset D.E} {A C : U m}
    (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root)
    (h1 : D.par v₂ = some η₁) (hs1 : D.src η₁ = v₁)
    (h2 : D.par v₃ = some η₂) (hs2 : D.src η₂ = v₂)
    (hη : ∀ v, D.par v ≠ some ηx) (hsrc : D.src ηx = v₃) (htgt : D.tgt ηx = v₂)
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : ηx ∈ SX)
    (hS : SuitableRep ρ (D.Gv v₁) (D.Ge η₀) (D.Ge η₁) A C)
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η) ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η τ) :=
  exists_insertions_not_surjective_UL ρ h0 hs0 hs1 hη
    (by rw [hsrc]; exact Desc.step h2 (by rw [hs2]; exact Desc.base h1))
    (Or.inr (by rw [htgt]; exact Desc.base h1)) hT hηt hS hdim

end

end CDCompact.TZ
