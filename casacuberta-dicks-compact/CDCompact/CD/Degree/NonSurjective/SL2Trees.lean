/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Degree.NonSurjective.EnlargedGauge
import CDCompact.CD.Representations.SuitableRepC

/-!
# [PSC25, Props. 7.1, 7.2]: hypothesis (D) for `SL₂(q)`, `q ≡ 13, 5 mod 24`

Corollaries of the enlarged gauge theorem `CDCompact.EnlargedGauge.exists_not_surjective_UL`,
stated for abstract Brown data with hypotheses on the shape near `v₂` and on the subgroup data.
The enlarged family is `L = lAt D v₂ X`: `X` at `v₂`, `G_v` elsewhere.

* `cd2_prop71` (`q ≡ 13 mod 24`, tree `v₀ →η₀ v₁ →η₁ v₂`, `v₁ →η₂ v₃`, `η̃ = η₃ : v₃ → g·v₀`):
  `X = Ĝ_{η₁}`; the only `SX`-edge at `v₂` is `η₁ = par v₂` (as target).
  `dim C(Ĝ_{v₂}) = (q − 1)/4 < (q − 1)²/8 = dim C(Ĝ_{η₁})`.
* `cd2_prop72` (`q ≡ 5 mod 24`, `q > 5`, path `v₀ →η₀ v₁ →η₂ v₃ →η₃ v₂`, `η̃ = η₁ : v₂ → g·v₀`):
  `X = Ĝ_{η₁} ⊔ Ĝ_{η₃}`; the `SX`-edges at `v₂` are `η₁` (source) and `η₃ = par v₂` (target).
  `|X| ≤ 12` and `z ∈ Ĝ_{η₁}`, `ρ(z) = −1` give `dim C(X) ≥ m²/6 > (q − 1)/4 = dim C(Ĝ_{v₂})`
  (`card_mul_finrank_ge`).

The trees themselves (beyond the edges at `v₂`) and the identity of `η̃` enter only through
`hT`, `hηt`, `hη` and `hdim`.

## Source

[PSC25, Props. 7.1, 7.2]. In the Lean proof of 7.2 the lower bound on the centralizer comes from
`SuitableRepC.card_mul_finrank_ge`, which plays the role of
[PSC25, Lemma 2.1].
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact.CD2NonSurj

noncomputable section

open Module BrownData CDCompact.SuitableRepC

variable {G : Type} [Group G] {m : ℕ}

section Lat

variable {D : BrownData.{0, 0, 0} G}

open Classical in
/-- The family `X` at `v₂`, `G_v` elsewhere. -/
def lAt (D : BrownData.{0, 0, 0} G) (v₂ : D.V) (X : Subgroup G) : D.V → Subgroup G :=
  fun v => if v = v₂ then X else D.Gv v

theorem lAt_self (v₂ : D.V) (X : Subgroup G) : lAt D v₂ X v₂ = X := by
  unfold lAt; exact if_pos rfl

theorem lAt_of_ne {v₂ v : D.V} (X : Subgroup G) (h : v ≠ v₂) : lAt D v₂ X v = D.Gv v := by
  unfold lAt; exact if_neg h

theorem egAdm_lAt {v₂ : D.V} {X : Subgroup G} {SX : Finset D.E}
    (hs : ∀ e ∈ SX, D.src e = v₂ → D.Ge e ≤ X)
    (ht : ∀ e ∈ SX, D.tgt e = v₂ → ∀ a ∈ D.Ge e, (D.g e)⁻¹ * a * D.g e ∈ X) :
    EGAdm (lAt D v₂ X) SX where
  src_le e he _ := by
    by_cases h : D.src e = v₂
    · rw [h, lAt_self]; exact hs e he h
    · rw [lAt_of_ne X h]; exact D.edge_le_src e
  tgt_conj e he _ a ha := by
    by_cases h : D.tgt e = v₂
    · rw [h, lAt_self]; exact ht e he h a ha
    · rw [lAt_of_ne X h]; exact D.edge_le_tgt e a ha

theorem sum_lAt [Fintype D.V] [DecidableEq D.V] {v₂ : D.V} (hv : v₂ ≠ D.root) (X : Subgroup G)
    (f : Subgroup G → ℕ) :
    ∑ v ∈ Finset.univ.erase D.root, ((f (lAt D v₂ X v) : ℤ) - f (D.Gv v)) =
      (f X : ℤ) - f (D.Gv v₂) := by
  rw [Finset.sum_eq_single_of_mem v₂ (Finset.mem_erase.2 ⟨hv, Finset.mem_univ _⟩)
    (fun b _ hb => by rw [lAt_of_ne X hb, sub_self]), lAt_self]

theorem ne_root_of_par {v : D.V} {e : D.E} (h : D.par v = some e) : v ≠ D.root := by
  intro hv
  rw [hv, D.par_root] at h
  cases h

end Lat

variable {D : BrownData.{0, 0, 0} G} [Fintype D.E] [Fintype D.V] [DecidableEq D.V]

/-- **[PSC25, Prop. 7.1]** (`q ≡ 13 mod 24`): hypothesis (D) of the criterion. `η₁ = par v₂` is the
only `SX`-edge at `v₂` (no `SX`-edge has source `v₂`); `dim C(Ĝ_{v₂}) = (q − 1)/4`,
`dim C(Ĝ_{η₁}) = (q − 1)²/8` (`SL2RepFacts.dimCent_p`, `dimCent_c`, up to conjugation). -/
theorem cd2_prop71 (ρ : G →* U m) {v₂ : D.V} {η₁ η : D.E} {SX : Finset D.E} {q : ℕ}
    (h1 : D.par v₂ = some η₁)
    (hsrc2 : ∀ e ∈ SX, D.src e ≠ v₂) (htgt2 : ∀ e ∈ SX, D.tgt e = v₂ → e = η₁)
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : η ∈ SX) (hη : ∀ v, D.par v ≠ some η)
    (hq : q % 24 = 13)
    (hp : Comb.dimCent (ULI m) (toUL ρ) (D.Gv v₂) = (q - 1) / 4)
    (hc : Comb.dimCent (ULI m) (toUL ρ) (D.Ge η₁) = (q - 1) ^ 2 / 8)
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η' : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η') ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η' τ) := by
  have hL : EGAdm (lAt D v₂ (D.Ge η₁)) SX := by
    refine egAdm_lAt (fun e he h => absurd h (hsrc2 e he)) ?_
    intro e he h a ha
    obtain rfl := htgt2 e he h
    rw [D.par_g h1, inv_one, one_mul, mul_one]
    exact ha
  have key : (q - 1) / 4 < (q - 1) ^ 2 / 8 := by
    have hn : 12 ≤ q - 1 := by omega
    have h4 := Nat.div_mul_le_self (q - 1) 4
    have h8 : ((q - 1) / 4 + 1) * 8 ≤ (q - 1) ^ 2 := by nlinarith
    have := (Nat.le_div_iff_mul_le (by norm_num : 0 < 8)).2 h8
    omega
  refine EnlargedGauge.exists_not_surjective_UL ρ hL hT hηt hη ?_ hdim
  rw [sum_lAt (ne_root_of_par h1) _ (Comb.dimCent (ULI m) (toUL ρ)), hc, hp]
  exact sub_pos.2 (by exact_mod_cast key)

/-- **[PSC25, Prop. 7.2]** (`q ≡ 5 mod 24`, `q > 5`): hypothesis (D) of the criterion. The
`SX`-edges at `v₂` are `η₁` (as source) and `η₃ = par v₂` (as target); `|Ĝ_{η₁} ⊔ Ĝ_{η₃}| ≤ 12`,
`z ∈ Ĝ_{η₁}` with `ρ(z) = −1`, `m = (q − 1)/2`, `dim C(Ĝ_{v₂}) = (q − 1)/4`. -/
theorem cd2_prop72 [Finite G] (ρ : G →* U m) {v₂ : D.V} {η₁ η₃ η : D.E} {SX : Finset D.E}
    {q : ℕ} {z : G}
    (h3 : D.par v₂ = some η₃)
    (hsrc2 : ∀ e ∈ SX, D.src e = v₂ → e = η₁) (htgt2 : ∀ e ∈ SX, D.tgt e = v₂ → e = η₃)
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : η ∈ SX) (hη : ∀ v, D.par v ≠ some η)
    (hq : q % 24 = 5) (hq5 : 5 < q) (hm : m = (q - 1) / 2)
    (hp : Comb.dimCent (ULI m) (toUL ρ) (D.Gv v₂) = (q - 1) / 4)
    (hcard : Nat.card (D.Ge η₁ ⊔ D.Ge η₃ : Subgroup G) ≤ 12)
    (hz1 : z ≠ 1) (hzL : z ∈ D.Ge η₁) (hzρ : (ρ z : Matrix (Fin m) (Fin m) ℂ) = -1)
    (hdim : ∑ e ∈ SX, (Comb.dimCent (ULI m) (toUL ρ) (D.Ge e) : ℤ) -
      ∑ v, (Comb.dimCent (ULI m) (toUL ρ) (D.Gv v) : ℤ) +
        Comb.dimCent (ULI m) (toUL ρ) (D.Gv D.root) = (m : ℤ) ^ 2) :
    ∃ (cc cc' : D.V → UL m) (η' : D.E), D.IsAdmissibleInsertion (toUL ρ) cc ∧
      D.IsAdmissibleInsertion (toUL ρ) cc' ∧ (∀ v, D.par v ≠ some η') ∧
      ¬ Function.Surjective (fun τ : D.Moduli (toUL ρ) => D.deformX (toUL ρ) cc cc' η' τ) := by
  set X : Subgroup G := D.Ge η₁ ⊔ D.Ge η₃ with hX
  have hL : EGAdm (lAt D v₂ X) SX := by
    refine egAdm_lAt ?_ ?_
    · intro e he h
      obtain rfl := hsrc2 e he h
      exact le_sup_left
    · intro e he h a ha
      obtain rfl := htgt2 e he h
      rw [D.par_g h3, inv_one, one_mul, mul_one]
      exact Subgroup.mem_sup_right ha
  have hge := card_mul_finrank_ge ρ X hz1 (Subgroup.mem_sup_left hzL) hzρ
  have hd : Comb.dimCent (ULI m) (toUL ρ) X = finrank ℂ (commutantOn ρ X) :=
    dimCent_UL_eq_finrank_commutantOn ρ X
  set d := finrank ℂ (commutantOn ρ X) with hddef
  have h12 : Nat.card X * d ≤ 12 * d := Nat.mul_le_mul_right d hcard
  have key : (q - 1) / 4 < d := by
    by_contra hle
    push_neg at hle
    have hm14 : 14 ≤ m := by omega
    have hdm : d * 2 ≤ m := by omega
    nlinarith
  refine EnlargedGauge.exists_not_surjective_UL ρ hL hT hηt hη ?_ hdim
  rw [sum_lAt (ne_root_of_par h3) _ (Comb.dimCent (ULI m) (toUL ρ)), hd, hp]
  exact sub_pos.2 (by exact_mod_cast key)

end

end CDCompact.CD2NonSurj
