/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzSolv
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SemiGen
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.Frobenius

/-!
# `Sz(q)`: the fixed points of a Frobenius power

`σ = frobPow m : x ↦ x^{2^m}` (`m ∣ 2n+1`), `K = 𝔽_{2^m}`
its fixed field, `Fix = C_{Sz(q)}(⟨σ⟩)` (`Gen.fixZ szFa ⟨σ⟩`).

* `mem_Fix_iff`, and the elementwise description of `Fix ⊓ S`, `Fix ⊓ T`, `Fix ⊓ B`, `Fix ⊓ N`
  (entries in `K`), with `|Fix ⊓ S| = |K|²`, `|Fix ⊓ T| = |K| - 1`, `|Fix ⊓ B| = (|K|-1)|K|²`,
  `|Fix ⊓ N| = 2(|K|-1)`;
* `card_Fix`: `|Fix| = (|K|-1)|K|²(1 + |K|²)` (Bruhat: `Fix = Fix_B ⊔ Fix_B w Fix_S`, uniqueness
  in the big cell);
* `Fix_equiv`: `Fix ≅ Sz(2^(2j+1))` when `m = 2j+1`, `j ≥ 1` (it contains the subfield subgroup,
  of the same order).
-/

open TauCeti TauCeti.Suzuki

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open CDCompact.Suzuki PSL2

variable {n : ℕ} [Fintype (GaloisField 2 (2 * n + 1))] [DecidableEq (GaloisField 2 (2 * n + 1))]

/-- `x ↦ x^{2^m}` on `𝔽_q`. -/
abbrev sig (n m : ℕ) [Fintype (GaloisField 2 (2 * n + 1))]
    [DecidableEq (GaloisField 2 (2 * n + 1))] : Fq n ≃+* Fq n :=
  (frobPow m : GaloisField 2 (2 * n + 1) ≃+* GaloisField 2 (2 * n + 1))

/-- Its fixed field. -/
abbrev Kf (n m : ℕ) [Fintype (GaloisField 2 (2 * n + 1))]
    [DecidableEq (GaloisField 2 (2 * n + 1))] : Subfield (Fq n) := subfieldPow (F := Fq n) m

/-- The centralizer of `⟨σ⟩` in `Sz(q)`. -/
abbrev Fix (n m : ℕ) [Fintype (GaloisField 2 (2 * n + 1))]
    [DecidableEq (GaloisField 2 (2 * n + 1))] : Subgroup (G n) :=
  Gen.fixZ (szFa : (Fq n ≃+* Fq n) →* MulAut (G n)) (Subgroup.zpowers (sig n m))

variable {m : ℕ}

theorem sig_eq_iff (x : Fq n) : sig n m x = x ↔ x ∈ Kf n m := by
  show _ ↔ x ∈ subfieldPow (F := Fq n) m
  rw [mem_subfieldPow_iff, sig, frobPow_apply']

/-- The stabilizer of `g` in `Aut 𝔽_q`. -/
def stabSz (g : G n) : Subgroup (Fq n ≃+* Fq n) where
  carrier := {c | szFa c g = g}
  mul_mem' {a b} ha hb := by
    simp only [Set.mem_setOf_eq] at *; rw [map_mul, MulAut.mul_apply, hb, ha]
  one_mem' := by simp
  inv_mem' {a} ha := by
    simp only [Set.mem_setOf_eq] at *
    conv_lhs => rw [← ha]
    exact szFa_inv_apply a g

theorem mem_Fix_iff {g : G n} : g ∈ Fix n m ↔ szFa (sig n m) g = g := by
  constructor
  · intro h; exact h _ (Subgroup.mem_zpowers _)
  · intro h c hc
    exact ((Subgroup.zpowers_le (H := stabSz g)).mpr h) hc

theorem szFa_hu (c : Fq n ≃+* Fq n) (κ : (Fq n)ˣ) (a b : Fq n) :
    szFa c (h n κ * u n a b) = h n (Units.map c.toRingHom.toMonoidHom κ) * u n (c a) (c b) := by
  rw [map_mul, szFa_h, szFa_u]

theorem hu_mem_Fix_iff {κ : (Fq n)ˣ} {a b : Fq n} :
    h n κ * u n a b ∈ Fix n m ↔ (κ : Fq n) ∈ Kf n m ∧ a ∈ Kf n m ∧ b ∈ Kf n m := by
  rw [mem_Fix_iff, szFa_hu, h_mul_u_inj, ← sig_eq_iff, ← sig_eq_iff, ← sig_eq_iff, Units.ext_iff]
  rfl

theorem u_mem_Fix_iff {a b : Fq n} : u n a b ∈ Fix n m ↔ a ∈ Kf n m ∧ b ∈ Kf n m := by
  have := hu_mem_Fix_iff (n := n) (m := m) (κ := 1) (a := a) (b := b)
  rw [show h n 1 = 1 from h_eq_one_iff.mpr rfl, one_mul] at this
  rw [this]
  simp only [Units.val_one, (Kf n m).one_mem, true_and]

theorem h_mem_Fix_iff {κ : (Fq n)ˣ} : h n κ ∈ Fix n m ↔ (κ : Fq n) ∈ Kf n m := by
  have := hu_mem_Fix_iff (n := n) (m := m) (κ := κ) (a := 0) (b := 0)
  rw [show u n 0 0 = 1 from u_eq_one_iff.mpr ⟨rfl, rfl⟩, mul_one] at this
  rw [this]
  simp only [(Kf n m).zero_mem, and_true]

theorem w_mem_Fix : w n ∈ Fix n m := mem_Fix_iff.mpr (szFa_w _)

/-! ### Orders -/

theorem card_Fix_S : Nat.card ↥(Fix n m ⊓ S n) = Nat.card (Kf n m) ^ 2 := by
  rw [sq, ← Nat.card_prod]
  symm
  refine Nat.card_eq_of_bijective (fun p => ⟨u n p.1 p.2,
    u_mem_Fix_iff.mpr ⟨p.1.2, p.2.2⟩, u_mem_S _ _⟩) ⟨?_, ?_⟩
  · rintro ⟨a, b⟩ ⟨c, d⟩ hx
    have := u_inj.mp (congrArg Subtype.val hx)
    exact Prod.ext (Subtype.ext this.1) (Subtype.ext this.2)
  · rintro ⟨x, hxF, hxS⟩
    obtain ⟨a, b, rfl⟩ := mem_S.mp hxS
    obtain ⟨ha, hb⟩ := u_mem_Fix_iff.mp hxF
    exact ⟨(⟨a, ha⟩, ⟨b, hb⟩), rfl⟩

theorem card_Fix_T : Nat.card ↥(Fix n m ⊓ T n) = Nat.card (Kf n m) - 1 := by
  rw [← card_unitsK]
  symm
  refine Nat.card_eq_of_bijective (fun κ => ⟨h n κ, h_mem_Fix_iff.mpr ((mem_unitsK _).mp κ.2),
    h_mem_T _⟩) ⟨?_, ?_⟩
  · intro κ μ hx
    exact Subtype.ext (h_injective (congrArg Subtype.val hx))
  · rintro ⟨x, hxF, hxT⟩
    obtain ⟨κ, rfl⟩ := mem_T.mp hxT
    exact ⟨⟨κ, (mem_unitsK _).mpr (h_mem_Fix_iff.mp hxF)⟩, rfl⟩

theorem card_Fix_B :
    Nat.card ↥(Fix n m ⊓ B n) = (Nat.card (Kf n m) - 1) * Nat.card (Kf n m) ^ 2 := by
  rw [← card_unitsK, sq, ← Nat.card_prod, ← Nat.card_prod]
  symm
  refine Nat.card_eq_of_bijective (fun p => ⟨h n p.1 * u n p.2.1 p.2.2,
    hu_mem_Fix_iff.mpr ⟨(mem_unitsK _).mp p.1.2, p.2.1.2, p.2.2.2⟩,
    mem_B.mpr ⟨_, _, _, rfl⟩⟩) ⟨?_, ?_⟩
  · rintro ⟨κ, a, b⟩ ⟨μ, c, d⟩ hx
    obtain ⟨h1, h2, h3⟩ := h_mul_u_inj.mp (congrArg Subtype.val hx)
    exact Prod.ext (Subtype.ext h1) (Prod.ext (Subtype.ext h2) (Subtype.ext h3))
  · rintro ⟨x, hxF, hxB⟩
    obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hxB
    obtain ⟨h1, h2, h3⟩ := hu_mem_Fix_iff.mp hxF
    exact ⟨(⟨κ, (mem_unitsK _).mpr h1⟩, ⟨a, h2⟩, ⟨b, h3⟩), rfl⟩

theorem card_Fix_N (hn : 1 ≤ n) :
    Nat.card ↥(Fix n m ⊓ N n) = 2 * (Nat.card (Kf n m) - 1) := by
  have hle : Fix n m ⊓ T n ≤ Fix n m ⊓ N n := inf_le_inf_left _ T_le_N
  have hwN : w n ∈ Fix n m ⊓ N n := ⟨w_mem_Fix, w_mem_N⟩
  have hwT : w n ∉ T n := fun h => w_not_mem_B (T_le_B h)
  have hidx : ((Fix n m ⊓ T n).subgroupOf (Fix n m ⊓ N n)).index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨w n, hwN⟩, fun b => ?_⟩
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    unfold Xor
    have hbF := b.2.1
    rcases mem_N_cases hn b.2.2 with h | h
    · refine Or.inr ⟨⟨hbF, h⟩, fun h' => hwT ?_⟩
      have := (T n).mul_mem ((T n).inv_mem h) h'.2
      rwa [inv_mul_cancel_left] at this
    · refine Or.inl ⟨⟨(Fix n m).mul_mem hbF w_mem_Fix, h⟩, fun h' => hwT ?_⟩
      have := (T n).mul_mem ((T n).inv_mem h'.2) h
      rwa [inv_mul_cancel_left] at this
  have h := Subgroup.card_mul_index ((Fix n m ⊓ T n).subgroupOf (Fix n m ⊓ N n))
  rw [hidx, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv, card_Fix_T] at h
  rw [← h, mul_comm]

/-! ### Bruhat count -/

theorem w_mul_h (κ : (Fq n)ˣ) : w n * h n κ = h n κ⁻¹ * w n := by
  have := w_mul_h_mul_w (n := n) κ
  calc w n * h n κ = w n * h n κ * w n * w n := by rw [mul_assoc (w n * h n κ), w_mul_w, mul_one]
    _ = h n κ⁻¹ * w n := by rw [this]

theorem exists_bruhat (hn : 1 ≤ n) {x : G n} (hx : x ∉ B n) :
    ∃ β ∈ B n, ∃ s ∈ S n, x = β * w n * s := by
  rcases mem_B_or hn x with h | ⟨b₁, hb₁, b₂, hb₂, rfl⟩
  · exact absurd h hx
  · obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hb₂
    refine ⟨b₁ * h n κ⁻¹, (B n).mul_mem hb₁ (h_mem_B _), u n a b, u_mem_S _ _, ?_⟩
    rw [mul_assoc b₁ (h n κ⁻¹), ← w_mul_h, ← mul_assoc, ← mul_assoc, mul_assoc _ (h n κ)]

theorem bw_not_mem_B {β s : G n} (hβ : β ∈ B n) (hs : s ∈ S n) : β * w n * s ∉ B n := by
  intro h
  apply w_not_mem_B (n := n)
  have := (B n).mul_mem ((B n).mul_mem ((B n).inv_mem hβ) h) ((B n).inv_mem (S_le_B hs))
  rwa [show β⁻¹ * (β * w n * s) * s⁻¹ = w n by group] at this

theorem card_Fix (hn : 1 ≤ n) : Nat.card (Fix n m) =
    (Nat.card (Kf n m) - 1) * Nat.card (Kf n m) ^ 2 * (1 + Nat.card (Kf n m) ^ 2) := by
  classical
  set P : Fix n m → Prop := fun x => (x : G n) ∈ B n
  have e1 : {x : Fix n m // P x} ≃ ↥(Fix n m ⊓ B n) :=
    { toFun := fun x => ⟨x.1, x.1.2, x.2⟩
      invFun := fun x => ⟨⟨x.1, x.2.1⟩, x.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have hc2 : Nat.card {x : Fix n m // ¬ P x} =
      Nat.card ↥(Fix n m ⊓ B n) * Nat.card ↥(Fix n m ⊓ S n) := by
    rw [← Nat.card_prod]
    symm
    refine Nat.card_eq_of_bijective (fun p => ⟨⟨p.1.1 * w n * p.2.1,
      (Fix n m).mul_mem ((Fix n m).mul_mem p.1.2.1 w_mem_Fix) p.2.2.1⟩,
      bw_not_mem_B p.1.2.2 p.2.2.2⟩) ⟨?_, ?_⟩
    · rintro ⟨β, s⟩ ⟨β', s'⟩ hx
      have he : (β : G n) * w n * s = β' * w n * s' := congrArg (fun y => (y.1 : G n)) hx
      have hβ := eq_of_mul_w_mul hn β.2.2 β'.2.2 s.2.2 s'.2.2 he
      rw [hβ, mul_right_inj] at he
      exact Prod.ext (Subtype.ext hβ) (Subtype.ext he)
    · rintro ⟨⟨x, hxF⟩, hxB⟩
      obtain ⟨β, hβ, s, hs, rfl⟩ := exists_bruhat hn hxB
      have hfix := mem_Fix_iff.mp hxF
      rw [map_mul, map_mul, szFa_w] at hfix
      have hβ' := eq_of_mul_w_mul hn (szStable_B _ _ hβ) hβ (szStable_S _ _ hs) hs hfix
      rw [hβ', mul_right_inj] at hfix
      exact ⟨(⟨β, mem_Fix_iff.mpr hβ', hβ⟩, ⟨s, mem_Fix_iff.mpr hfix, hs⟩), rfl⟩
  rw [← Nat.card_congr (Equiv.sumCompl P), Nat.card_sum, Nat.card_congr e1, hc2, card_Fix_B,
    card_Fix_S]
  ring

/-! ### `|K| = 2^m` and `Fix ≅ Sz(q₀)` -/

theorem card_Kf (hm : m ∣ 2 * n + 1) (hm0 : m ≠ 0) : Nat.card (Kf n m) = 2 ^ m :=
  card_subfieldPow_galoisField 2 (2 * n + 1) m (by omega) hm0 hm

theorem card_Fix' (hn : 1 ≤ n) (hm : m ∣ 2 * n + 1) (hm0 : m ≠ 0) : Nat.card (Fix n m) =
    (2 ^ m) ^ 2 * ((2 ^ m) ^ 2 + 1) * (2 ^ m - 1) := by
  rw [card_Fix hn, card_Kf hm hm0]; ring

/-- **`C_{Sz(q)}(σ) ≅ Sz(2^(2j+1))`** for `m = 2j+1`, `j ≥ 1`. -/
theorem Fix_equiv (hn : 1 ≤ n) {j : ℕ} (hj : 1 ≤ j) (hmj : 2 * j + 1 = m)
    (hm : m ∣ 2 * n + 1) : Nonempty (Fix n m ≃* G j) := by
  subst hmj
  obtain ⟨φ, hφ⟩ := exists_embedding hm
  have hK : ∀ a : Fq j, φ a ∈ Kf n (2 * j + 1) := by
    intro a
    show φ a ∈ subfieldPow (F := Fq n) (2 * j + 1)
    rw [mem_subfieldPow_iff, GaloisField.ringChar_eq, ← map_pow, pow_q]
  have hle : (incl φ hφ).range ≤ Fix n (2 * j + 1) := by
    rintro _ ⟨y, rfl⟩
    apply mem_Fix_iff.mpr
    apply Subtype.ext
    apply Matrix.GeneralLinearGroup.ext
    intro i k
    change sig n (2 * j + 1) (φ (((y : GL (Fin 4) (Fq j)) : Matrix (Fin 4) (Fin 4) (Fq j)) i k)) =
      φ (((y : GL (Fin 4) (Fq j)) : Matrix (Fin 4) (Fin 4) (Fq j)) i k)
    exact (sig_eq_iff _).mpr (hK _)
  have heq : (incl φ hφ).range = Fix n (2 * j + 1) := by
    refine Subgroup.eq_of_le_of_card_ge hle (le_of_eq ?_)
    rw [card_Fix' hn hm (by omega), card_range_incl, card_suzukiGroup hj]
  exact ⟨(MulEquiv.subgroupCongr heq.symm).trans (MonoidHom.ofInjective (incl_injective φ hφ)).symm⟩

end CDCompact.AutPrimeIndex

end
