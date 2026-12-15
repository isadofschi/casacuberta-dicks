/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.BorelChar

/-!
# Linear characters of `B` and their induced characters

The linear characters of `B` are `λ_φ(h(κ)u(a,b)) = φ(κ)`, `φ` a character of `𝔽_q^×`
(`AddChar (Additive 𝔽_q^×) ℂ`). For `Φ_φ = Ind_B^G λ_φ`:
* values on `B`: `Φ_φ(1) = q²+1`, `Φ_φ = 1` on `S^#` (an element of `S^#` fixes only `S`),
  `Φ_φ(h(κ)) = φ(κ) + φ(κ⁻¹)` for `κ ≠ 1` (`h(κ)` fixes exactly `S` and `S^w`);
* `⟨Φ_φ, Φ_ψ⟩ = O(φ,ψ) + O(φ,ψ⁻¹)`, `O(φ,ψ) = [φ = ψ]` (two-point Mackey, through Frobenius
  and the values on `B` only);
* hence `Φ_φ` is real, `‖Φ_φ‖² = 1 + [φ = 1]`, `⟨Φ_φ, 1⟩ = [φ = 1]`.

**`linear_orth`**: an irreducible character `χ` of `G` that is not real-valued satisfies
`⟨χ|_B, λ_φ⟩ = 0` for all `φ` (Bessel against `χ, χ̄` and `1`), so by Fourier inversion on `𝔽_q^×`
it vanishes on `T^#` and `Σ_{s∈S} χ(s) = 0`.
-/

open CDCompact.Suzuki CDCompact.Suzuki.Points CFSG CFSG.TwoRankLowerBound.Helpers
  CDCompact.TIInduction
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

/-! ### Fixed points of the Sylow action -/

theorem smul_sylow_of_conj_mem_B (hn : 1 ≤ n) {g t : G n} (hg : g⁻¹ * t * g ∈ B n) :
    t • (g • sylowS hn) = g • sylowS hn := by
  rw [B_eq_nz hn, mem_nz] at hg
  have := congrArg (fun P => g • P) hg
  simp only [smul_smul] at this
  rwa [show g * (g⁻¹ * t * g) = t * g by group, mul_smul] at this

/-- An element of `S^#` fixes only `S`. -/
theorem mem_B_of_conj_S (hn : 1 ≤ n) {s : G n} (hs : s ∈ S n) (h1 : s ≠ 1) {g : G n}
    (hg : g⁻¹ * s * g ∈ B n) : g ∈ B n := by
  have hfix := smul_sylow_of_conj_mem_B hn hg
  rw [B_eq_nz hn, mem_nz]
  by_contra hne
  have := inf_nz_eq_bot (torusData hn) hne
  have hs' : s ∈ ((sylowS hn : Subgroup (G n)) ⊓ nz (g • sylowS hn)) :=
    ⟨hs, mem_nz.mpr hfix⟩
  rw [this, Subgroup.mem_bot] at hs'
  exact h1 hs'

/-- `h(κ)`, `κ ≠ 1`, fixes only `S` and `S^w`. -/
theorem mem_B_or_of_conj_h (hn : 1 ≤ n) {κ : (Fq n)ˣ} (hκ : κ ≠ 1) {g : G n}
    (hg : g⁻¹ * h n κ * g ∈ B n) : g ∈ B n ∨ w n * g ∈ B n := by
  have hfix := smul_sylow_of_conj_mem_B hn hg
  have ht : h n κ ∈ tor (sylowS hn) (sylowS' hn) := by rw [← T_eq_tor hn]; exact h_mem_T κ
  have ht1 : h n κ ≠ 1 := fun e => hκ (h_eq_one_iff.mp e)
  rcases eq_or_eq_of_fix (torusData hn) (sylowS'_ne hn).symm ht ht1 hfix with e | e
  · left; rw [B_eq_nz hn, mem_nz]; exact e
  · right
    rw [B_eq_nz hn, mem_nz, mul_smul, e, w_smul_sylowS']

/-- `g⁻¹ h(κ) g = (wg)⁻¹ h(κ⁻¹) (wg)`. -/
theorem conj_h_w (κ : (Fq n)ˣ) (g : G n) :
    g⁻¹ * h n κ * g = (w n * g)⁻¹ * h n κ⁻¹ * (w n * g) := by
  have hw := w_mul_h_mul_w (n := n) κ⁻¹
  rw [inv_inv] at hw
  rw [mul_inv_rev, w_inv, ← hw]
  group

/-- `h(κ)u(a,b)` is conjugate to `h(κ)` for `κ ≠ 1`. -/
theorem exists_conj_hu (hn : 1 ≤ n) {κ : (Fq n)ˣ} (hκ : κ ≠ 1) (a b : Fq n) :
    ∃ y : G n, y * h n κ * y⁻¹ = h n κ * u n a b := by
  set t := h n κ with ht
  have htS : ∀ s ∈ S n, s * t * s⁻¹ * t⁻¹ ∈ S n := by
    intro s hs
    have : t * s⁻¹ * t⁻¹ ∈ S n :=
      (Subgroup.mem_normalizer_iff.mp (T_le_normalizer_S (h_mem_T κ)) _).mp (inv_mem hs)
    simpa [mul_assoc] using mul_mem hs this
  -- `C_S(t) = 1`
  have hcen : ∀ x ∈ S n, x * t = t * x → x = 1 := by
    intro x hx hxt
    obtain ⟨c, d, rfl⟩ := mem_S.mp hx
    have e := h_conj_u κ c d
    rw [← ht, ← hxt, mul_assoc, mul_inv_cancel, mul_one, u_inj] at e
    obtain ⟨e1, e2⟩ := e
    have hc : c = 0 := by
      by_contra hc
      apply hκ
      apply theta_div_sq_eq_one hn
      exact mul_right_cancel₀ hc (e1.symm.trans (one_mul c).symm)
    have hd : d = 0 := by
      by_contra hd
      apply hκ
      apply theta_unit_eq_one
      have hne : (κ : Fq n) ^ 2 ^ (n + 1) ≠ 0 := pow_ne_zero _ κ.ne_zero
      rw [eq_div_iff hne] at e2
      exact mul_left_cancel₀ hd (e2.trans (mul_one d).symm)
    rw [hc, hd, u_zero_zero]
  let f : ↥(S n) → ↥(S n) := fun s => ⟨(s : G n) * t * (s : G n)⁻¹ * t⁻¹, htS s s.2⟩
  have hf : Function.Injective f := by
    intro s s' hss
    have e : (s : G n) * t * (s : G n)⁻¹ * t⁻¹ = s' * t * (s' : G n)⁻¹ * t⁻¹ :=
      congrArg Subtype.val hss
    have e' : ((s' : G n)⁻¹ * s) * t = t * ((s' : G n)⁻¹ * s) := by
      calc ((s' : G n)⁻¹ * s) * t = (s' : G n)⁻¹ * (s * t * (s : G n)⁻¹ * t⁻¹) * t * s := by group
        _ = (s' : G n)⁻¹ * (s' * t * (s' : G n)⁻¹ * t⁻¹) * t * s := by rw [e]
        _ = t * ((s' : G n)⁻¹ * s) := by group
    have := hcen _ (mul_mem (inv_mem s'.2) s.2) e'
    exact Subtype.ext (by simpa [inv_mul_eq_one, eq_comm] using this)
  have htarget : t * u n a b * t⁻¹ ∈ S n := by
    rw [ht, h_conj_u]; exact u_mem_S _ _
  obtain ⟨s, hs⟩ := (Finite.injective_iff_surjective.mp hf) ⟨_, htarget⟩
  refine ⟨s, ?_⟩
  have e : (s : G n) * t * (s : G n)⁻¹ * t⁻¹ = t * u n a b * t⁻¹ := congrArg Subtype.val hs
  calc (s : G n) * t * (s : G n)⁻¹ = ((s : G n) * t * (s : G n)⁻¹ * t⁻¹) * t := by group
    _ = t * u n a b * t⁻¹ * t := by rw [e]
    _ = t * u n a b := by group

/-! ### The torus coordinate and linear characters -/

def ent (x : G n) : Fq n := ((x : GL (Fin 4) (Fq n)) : Matrix (Fin 4) (Fin 4) (Fq n)) 0 0

theorem ent_hu (κ : (Fq n)ˣ) (a b : Fq n) : ent (h n κ * u n a b) = κ :=
  torus_mul_unipotent_apply_zero_zero κ a b

theorem ent_ne_zero (x : ↥(B n)) : ent (x : G n) ≠ 0 := by
  obtain ⟨κ, a, b, hx⟩ := mem_B.mp x.2
  rw [← hx, ent_hu]; exact κ.ne_zero

/-- The torus coordinate `B → 𝔽_q^×`. -/
def κB (n : ℕ) : ↥(B n) →* (Fq n)ˣ where
  toFun x := Units.mk0 (ent (x : G n)) (ent_ne_zero x)
  map_one' := by
    apply Units.ext
    simp only [Units.val_mk0, OneMemClass.coe_one, Units.val_one]
    have := ent_hu (n := n) 1 0 0
    rwa [h_one, u_zero_zero, one_mul] at this
  map_mul' x y := by
    apply Units.ext
    simp only [Units.val_mk0, Subgroup.coe_mul, Units.val_mul]
    exact entry_mul_of_mem_B x.2 y

theorem κB_hu (κ : (Fq n)ˣ) (a b : Fq n) : κB n (hB κ * uB a b) = κ :=
  Units.ext (ent_hu κ a b)

theorem κB_of_mem_S {x : ↥(B n)} (hx : (x : G n) ∈ S n) : κB n x = 1 := by
  obtain ⟨a, b, hab⟩ := mem_S.mp hx
  have : x = hB 1 * uB a b := Subtype.ext (by simp [hB, uB, h_one, hab])
  rw [this, κB_hu]

/-- `𝔽_q^×` in additive notation (a type synonym with its own instances). -/
def Uq (n : ℕ) : Type := Additive (Fq n)ˣ

instance : AddCommGroup (Uq n) := inferInstanceAs (AddCommGroup (Additive (Fq n)ˣ))
instance : Finite (Uq n) := inferInstanceAs (Finite (Additive (Fq n)ˣ))
noncomputable instance : Fintype (Uq n) := Fintype.ofFinite _
noncomputable instance : DecidableEq (Uq n) := Classical.decEq _

/-- `𝔽_q^× ≃ Uq`. -/
def ofU (n : ℕ) : (Fq n)ˣ ≃ Uq n := Additive.ofMul

theorem ofU_mul (κ μ : (Fq n)ˣ) : ofU n (κ * μ) = ofU n κ + ofU n μ := rfl
theorem ofU_one : ofU n 1 = 0 := rfl
theorem ofU_inv (κ : (Fq n)ˣ) : ofU n κ⁻¹ = -ofU n κ := rfl

theorem sum_Uq {M : Type*} [AddCommMonoid M] (f : Uq n → M) :
    ∑ x : Uq n, f x = ∑ κ : (Fq n)ˣ, f (ofU n κ) :=
  (Fintype.sum_equiv (ofU n) _ _ (fun _ => rfl)).symm

theorem card_Uq : Fintype.card (Uq n) = 2 ^ (2 * n + 1) - 1 := by
  rw [← Nat.card_eq_fintype_card, ← Nat.card_congr (ofU n), card_units_Fq]

/-- The linear character `λ_φ` of `B`. -/
def lam (φ : AddChar (Uq n) ℂ) : ↥(B n) →* ℂ where
  toFun x := φ (ofU n (κB n x))
  map_one' := by rw [map_one, ofU_one, AddChar.map_zero_eq_one]
  map_mul' x y := by rw [map_mul, ofU_mul, AddChar.map_add_eq_mul]

theorem lam_hu (φ : AddChar (Uq n) ℂ) (κ : (Fq n)ˣ) (a b : Fq n) :
    lam φ (hB κ * uB a b) = φ (ofU n κ) := by
  simp only [lam, MonoidHom.coe_mk, OneHom.coe_mk, κB_hu]

theorem lam_ne_zero (φ : AddChar (Uq n) ℂ) (x : ↥(B n)) : lam φ x ≠ 0 := by
  intro h0
  have := congrArg (· * lam φ x⁻¹) h0
  simp only [← map_mul, mul_inv_cancel, map_one, zero_mul] at this
  exact one_ne_zero this

theorem lam_conj (φ : AddChar (Uq n) ℂ) (x y : ↥(B n)) : lam φ (x⁻¹ * y * x) = lam φ y := by
  rw [map_mul, map_mul, map_inv]
  field_simp [lam_ne_zero φ x]

/-- `Φ_φ = Ind_B^G λ_φ`. -/
def Phi (φ : AddChar (Uq n) ℂ) : G n → ℂ := inducedFunction (B n) (fun x => lam φ x)

theorem Phi_mem (φ : AddChar (Uq n) ℂ) : Phi φ ∈ BlocksVChar (G n) :=
  inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure
    (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (lam φ)))

theorem Phi_class (φ : AddChar (Uq n) ℂ) : BlocksIsClassFunction (Phi φ) :=
  fun x g => inducedFunction_conjugate _ _ x g

theorem q_sub_one_ne_zero : (2 ^ (2 * n + 1) - 1 : ℂ) ≠ 0 := by
  intro h
  have : ((2 ^ (2 * n + 1) : ℕ) : ℂ) = ((1 : ℕ) : ℂ) := by push_cast; linear_combination h
  have := Nat.cast_injective this
  have : 2 ≤ 2 ^ (2 * n + 1) := Nat.le_self_pow (by omega) 2
  omega

theorem card_G_div (hn : 1 ≤ n) :
    (Nat.card (G n) : ℂ) / Nat.card ↥(B n) = (2 ^ (2 * n + 1)) ^ 2 + 1 := by
  rw [card_suzukiGroup hn, card_B]
  have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
  have hq : ((2 : ℂ) ^ (2 * n + 1)) ≠ 0 := pow_ne_zero _ two_ne_zero
  have hq' := q_sub_one_ne_zero (n := n)
  push_cast [hq1]
  field_simp

theorem Phi_one (hn : 1 ≤ n) (φ : AddChar (Uq n) ℂ) :
    Phi φ 1 = (2 ^ (2 * n + 1)) ^ 2 + 1 := by
  rw [Phi, inducedFunction_one, card_G_div hn, map_one, mul_one]

theorem Phi_S (hn : 1 ≤ n) (φ : AddChar (Uq n) ℂ) {s : G n} (hs : s ∈ S n) (h1 : s ≠ 1) :
    Phi φ s = 1 := by
  rw [Phi, inducedFunction_eq_sum_of_TI (B n) (B n) Subgroup.le_normalizer _ (S_le_B hs)
    (fun g hg => mem_B_of_conj_S hn hs h1 hg)]
  have : ∀ x : ↥(B n), lam φ ⟨(x : G n)⁻¹ * s * x, by
      exact (B n).mul_mem ((B n).mul_mem ((B n).inv_mem x.2) (S_le_B hs)) x.2⟩ = 1 := by
    intro x
    simp only [lam, MonoidHom.coe_mk, OneHom.coe_mk]
    rw [κB_of_mem_S, ofU_one, AddChar.map_zero_eq_one]
    have : (x : G n)⁻¹ ∈ Subgroup.normalizer ((S n : Subgroup (G n)) : Set (G n)) :=
      B_le_normalizer_S ((B n).inv_mem x.2)
    have := (Subgroup.mem_normalizer_iff.mp this s).mp hs
    simpa using this
  simp only [this, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one,
    ← Nat.card_eq_fintype_card]
  exact inv_mul_cancel₀ (by exact_mod_cast Nat.card_pos.ne')

theorem sum_mem_B_const (c : ℂ) :
    ∑ g : G n, (if g ∈ B n then c else 0) = Nat.card ↥(B n) * c := by
  rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  congr 1
  rw [Nat.card_eq_fintype_card, ← Fintype.card_coe]
  exact_mod_cast Fintype.card_congr (Equiv.subtypeEquivRight (by simp))

theorem Phi_T (hn : 1 ≤ n) (φ : AddChar (Uq n) ℂ) {κ : (Fq n)ˣ} (hκ : κ ≠ 1) :
    Phi φ (h n κ) = φ (ofU n κ) + φ (ofU n κ⁻¹) := by
  unfold Phi inducedFunction
  have hhκ : ∀ μ : (Fq n)ˣ, (⟨h n μ, h_mem_B μ⟩ : ↥(B n)) = hB μ * uB 0 0 :=
    fun μ => Subtype.ext (by simp [hB, uB])
  have hterm : ∀ g : G n, (if hm : g⁻¹ * h n κ * g ∈ B n then lam φ ⟨g⁻¹ * h n κ * g, hm⟩ else 0) =
      (if g ∈ B n then φ (ofU n κ) else 0) + (if w n * g ∈ B n then φ (ofU n κ⁻¹) else 0) := by
    intro g
    by_cases hm : g⁻¹ * h n κ * g ∈ B n
    · simp only [hm, ↓reduceDIte]
      rcases mem_B_or_of_conj_h hn hκ hm with hg | hg
      · have hwg : w n * g ∉ B n := fun h' =>
          w_not_mem_B (by simpa using (B n).mul_mem h' ((B n).inv_mem hg))
        simp only [hg, hwg, ↓reduceIte, add_zero]
        have e : (⟨g⁻¹ * h n κ * g, hm⟩ : ↥(B n)) =
            (⟨g, hg⟩ : ↥(B n))⁻¹ * ⟨h n κ, h_mem_B κ⟩ * ⟨g, hg⟩ := rfl
        rw [e, lam_conj, hhκ, lam_hu]
      · have hg' : g ∉ B n := fun h' =>
          w_not_mem_B (by simpa using (B n).mul_mem hg ((B n).inv_mem h'))
        simp only [hg, hg', ↓reduceIte, zero_add]
        have e : (⟨g⁻¹ * h n κ * g, hm⟩ : ↥(B n)) =
            (⟨w n * g, hg⟩ : ↥(B n))⁻¹ * ⟨h n κ⁻¹, h_mem_B κ⁻¹⟩ * ⟨w n * g, hg⟩ :=
          Subtype.ext (conj_h_w κ g)
        rw [e, lam_conj, hhκ, lam_hu]
    · simp only [hm, ↓reduceDIte]
      have h1 : g ∉ B n := fun hg => hm ((B n).mul_mem ((B n).mul_mem ((B n).inv_mem hg)
        (h_mem_B κ)) hg)
      have h2 : w n * g ∉ B n := by
        intro hg
        apply hm
        rw [conj_h_w κ g]
        exact (B n).mul_mem ((B n).mul_mem ((B n).inv_mem hg) (h_mem_B κ⁻¹)) hg
      simp only [h1, h2, ↓reduceIte, add_zero]
  simp only [hterm, Finset.sum_add_distrib]
  have hs2 : ∑ g : G n, (if w n * g ∈ B n then φ (ofU n κ⁻¹) else 0) =
      Nat.card ↥(B n) * φ (ofU n κ⁻¹) := by
    rw [Fintype.sum_equiv (Equiv.mulLeft (w n))
      (fun g => if w n * g ∈ B n then φ (ofU n κ⁻¹) else 0)
      (fun g => if g ∈ B n then φ (ofU n κ⁻¹) else 0) (fun _ => rfl)]
    exact sum_mem_B_const _
  rw [sum_mem_B_const, hs2, mul_add, ← mul_assoc, ← mul_assoc,
    inv_mul_cancel₀ (by exact_mod_cast Nat.card_pos.ne' : (Nat.card ↥(B n) : ℂ) ≠ 0),
    one_mul, one_mul]

/-! ### Orthogonality on `𝔽_q^×` -/

theorem conj_addChar (φ : AddChar (Uq n) ℂ) (x : Uq n) : starRingEnd ℂ (φ x) = φ (-x) :=
  (AddChar.map_neg_eq_conj φ x).symm

theorem addChar_ne_zero (φ : AddChar (Uq n) ℂ) (x : Uq n) : φ x ≠ 0 := by
  intro h0
  have := AddChar.map_add_eq_mul φ x (-x)
  rw [add_neg_cancel, AddChar.map_zero_eq_one, h0, zero_mul] at this
  exact one_ne_zero this

theorem inv_one_addChar : (1 : AddChar (Uq n) ℂ)⁻¹ = 1 := by
  ext x; rfl

/-- `Σ_κ φ(κ) conj ψ(κ) = (q−1)[φ = ψ]`. -/
theorem orth (φ ψ : AddChar (Uq n) ℂ) :
    ∑ κ : (Fq n)ˣ, φ (ofU n κ) * starRingEnd ℂ (ψ (ofU n κ)) =
      if φ = ψ then (2 ^ (2 * n + 1) - 1 : ℂ) else 0 := by
  rw [← sum_Uq (fun x => φ x * starRingEnd ℂ (ψ x))]
  have e : ∀ x, φ x * starRingEnd ℂ (ψ x) = (φ * ψ⁻¹) x := by
    intro x; rw [conj_addChar]; rfl
  simp only [e]
  rw [AddChar.sum_eq_ite]
  have hiff : (φ * ψ⁻¹ = 0) ↔ φ = ψ := mul_inv_eq_one
  by_cases hφ : φ = ψ
  · rw [ite_eq_left (hiff.mpr hφ), ite_eq_left hφ, card_Uq, Nat.cast_sub Nat.one_le_two_pow]
    push_cast; ring
  · rw [ite_eq_right (mt hiff.mp hφ), ite_eq_right hφ]

theorem eq_one_of_inv_eq (φ : AddChar (Uq n) ℂ) (h : φ⁻¹ = φ) : φ = 1 := by
  ext x
  have hodd : Odd (Fintype.card (Uq n)) := by
    rw [card_Uq]; exact odd_q_sub_one
  obtain ⟨k, hk⟩ := hodd
  have hx : x = 2 • ((k + 1) • x) := by
    rw [← mul_nsmul', show 2 * (k + 1) = Fintype.card (Uq n) + 1 by omega, add_nsmul,
      card_nsmul_eq_zero, zero_add, one_nsmul]
  have h2 : ∀ y, φ y * φ y = 1 := by
    intro y
    have hy : (φ y)⁻¹ = φ y := by
      have := congrArg (fun χ => χ y) h
      simpa only [AddChar.inv_apply', ] using this
    nth_rewrite 2 [← hy]
    exact mul_inv_cancel₀ (addChar_ne_zero φ y)
  rw [hx, two_nsmul, AddChar.map_add_eq_mul, h2]
  rfl

/-- Values of `Φ_ψ` on `B` (conjugated). -/
theorem conj_Phi_hu (hn : 1 ≤ n) (ψ : AddChar (Uq n) ℂ) (κ : (Fq n)ˣ) (a b : Fq n) :
    starRingEnd ℂ (Phi ψ (h n κ * u n a b)) = if κ = 1 then (1 + if a = 0 ∧ b = 0 then
      (2 ^ (2 * n + 1) : ℂ) ^ 2 else 0) else starRingEnd ℂ (ψ (ofU n κ)) + ψ (ofU n κ) := by
  split_ifs with hκ hab
  · rw [hκ, h_one, one_mul, hab.1, hab.2, u_zero_zero, Phi_one hn]
    simp only [map_add, map_pow, map_ofNat, map_one]; ring
  · rw [hκ, h_one, one_mul, Phi_S hn ψ (u_mem_S a b) (fun e => hab (u_eq_one_iff.mp e)),
      map_one, add_zero]
  · obtain ⟨y, hy⟩ := exists_conj_hu hn hκ a b
    rw [← hy, Phi_class ψ, Phi_T hn ψ hκ, map_add, conj_addChar ψ (ofU n κ⁻¹), ofU_inv,
      neg_neg]

theorem sum_one_add (c : ℂ) :
    ∑ a : Fq n, ∑ b : Fq n, (1 + if a = 0 ∧ b = 0 then c else 0) =
      (2 ^ (2 * n + 1) : ℂ) ^ 2 + c := by
  have hcard : ((Finset.univ : Finset (Fq n)).card : ℂ) = 2 ^ (2 * n + 1) := by
    rw [Finset.card_univ, ← Nat.card_eq_fintype_card, card_Fq]; push_cast; ring
  have : ∀ a : Fq n, ∑ b : Fq n, (1 + if a = 0 ∧ b = 0 then c else 0) =
      2 ^ (2 * n + 1) + if a = 0 then c else 0 := by
    intro a
    rw [Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, hcard, mul_one]
    congr 1
    by_cases ha : a = 0 <;> simp [ha]
  simp only [this, Finset.sum_add_distrib, Finset.sum_const, nsmul_eq_mul, hcard,
    Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
  ring

/-- `⟨Φ_φ, Φ_ψ⟩ = O(φ, ψ) + O(φ, ψ⁻¹)` (`O` normalized by `q − 1`). -/
theorem Phi_inner (hn : 1 ≤ n) (φ ψ : AddChar (Uq n) ℂ) :
    BlocksInnerProduct (Phi φ) (Phi ψ) = (2 ^ (2 * n + 1) - 1 : ℂ)⁻¹ *
      (∑ κ : (Fq n)ˣ, φ (ofU n κ) * starRingEnd ℂ (ψ (ofU n κ)) +
        ∑ κ : (Fq n)ˣ, φ (ofU n κ) * starRingEnd ℂ (ψ⁻¹ (ofU n κ))) := by
  rw [Phi, blocksInnerProduct_inducedFunction_left _ _ _ (Phi_class ψ)]
  simp only [BlocksInnerProduct]
  rw [sum_B, card_B]
  have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
  have hq0 : (2 ^ (2 * n + 1) : ℂ) ≠ 0 := pow_ne_zero _ two_ne_zero
  have hq10 := q_sub_one_ne_zero (n := n)
  have hinner : ∀ κ : (Fq n)ˣ, ∑ a : Fq n, ∑ b : Fq n,
      lam φ (hB κ * uB a b) * starRingEnd ℂ (Phi ψ ((hB κ * uB a b : ↥(B n)) : G n)) =
      (2 ^ (2 * n + 1) : ℂ) ^ 2 * (φ (ofU n κ) *
        (starRingEnd ℂ (ψ (ofU n κ)) + starRingEnd ℂ (ψ⁻¹ (ofU n κ)))) := by
    intro κ
    have hcard : ((Finset.univ : Finset (Fq n)).card : ℂ) = 2 ^ (2 * n + 1) := by
      rw [Finset.card_univ, ← Nat.card_eq_fintype_card, card_Fq]; push_cast; ring
    have hinv : starRingEnd ℂ (ψ⁻¹ (ofU n κ)) = ψ (ofU n κ) := by
      rw [conj_addChar]; show ψ (- -ofU n κ) = _; rw [neg_neg]
    simp only [lam_hu, Subgroup.coe_mul, coe_hB, coe_uB, conj_Phi_hu hn, ← Finset.mul_sum, hinv]
    split_ifs with hκ
    · rw [sum_one_add, hκ, ofU_one]; simp only [AddChar.map_zero_eq_one, map_one]; ring
    · simp only [Finset.sum_const, nsmul_eq_mul, hcard]; ring
  simp only [hinner, ← Finset.mul_sum, ← Finset.sum_add_distrib, ← mul_add]
  push_cast [hq1]
  field_simp

/-! ### Consequences -/

theorem inner_self_eq_zero {X : Type} [Group X] [Fintype X] {f : X → ℂ}
    (h : BlocksInnerProduct f f = 0) : f = 0 := by
  simp only [BlocksInnerProduct] at h
  have hc : (Nat.card X : ℂ)⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast Nat.card_pos.ne')
  have hs := (mul_eq_zero.mp h).resolve_left hc
  have hs' : ∑ x : X, (Complex.normSq (f x) : ℂ) = 0 := by
    rw [← hs]; exact Finset.sum_congr rfl fun x _ => by rw [Complex.mul_conj]
  have hr : ∑ x : X, Complex.normSq (f x) = 0 := by exact_mod_cast hs'
  funext x
  have := (Finset.sum_eq_zero_iff_of_nonneg (fun x _ => Complex.normSq_nonneg (f x))).mp hr x
    (Finset.mem_univ x)
  simpa using this

theorem conj_Phi (φ : AddChar (Uq n) ℂ) (g : G n) :
    starRingEnd ℂ (Phi φ g) = Phi φ⁻¹ g := by
  rw [Phi, conj_inducedFunction, Phi]
  congr 1
  funext x
  simp only [lam, MonoidHom.coe_mk, OneHom.coe_mk, conj_addChar]
  rfl

/-- `Φ_φ` is real. -/
theorem Phi_real (hn : 1 ≤ n) (φ : AddChar (Uq n) ℂ) (g : G n) :
    starRingEnd ℂ (Phi φ g) = Phi φ g := by
  rw [conj_Phi]
  have h0 : BlocksInnerProduct (Phi φ⁻¹ - Phi φ) (Phi φ⁻¹ - Phi φ) = 0 := by
    rw [bip_sub_left, bip_sub_right, bip_sub_right, Phi_inner hn, Phi_inner hn, Phi_inner hn,
      Phi_inner hn]
    have hii : ∀ x : Uq n, (φ⁻¹)⁻¹ x = φ x := fun x => by
      show φ (- -x) = φ x; rw [neg_neg]
    simp only [hii]
    ring
  have := congrFun (inner_self_eq_zero h0) g
  simp only [Pi.sub_apply, Pi.zero_apply] at this
  exact sub_eq_zero.mp this

theorem Phi_norm (hn : 1 ≤ n) (φ : AddChar (Uq n) ℂ) :
    BlocksInnerProduct (Phi φ) (Phi φ) = if φ = 1 then 2 else 1 := by
  rw [Phi_inner hn, orth, orth, ite_eq_left rfl]
  have hq10 := q_sub_one_ne_zero (n := n)
  by_cases h1 : φ = 1
  · subst h1
    rw [inv_one_addChar, ite_eq_left rfl, ite_eq_left rfl]
    field_simp; ring
  · have : φ ≠ φ⁻¹ := fun e => h1 (eq_one_of_inv_eq φ e.symm)
    rw [ite_eq_right this, ite_eq_right h1, add_zero]
    field_simp

theorem Phi_inner_one (φ : AddChar (Uq n) ℂ) :
    BlocksInnerProduct (Phi φ) (fun _ => 1) = if φ = 1 then 1 else 0 := by
  rw [Phi, blocksInnerProduct_inducedFunction_left _ _ _ (fun _ _ => rfl)]
  simp only [BlocksInnerProduct, map_one, mul_one]
  rw [sum_B, card_B]
  simp only [lam_hu, Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  have hfull : ∑ κ : (Fq n)ˣ, (Fintype.card (Fq n) : ℂ) * ((Fintype.card (Fq n) : ℂ) *
      φ (ofU n κ)) = (2 ^ (2 * n + 1) : ℂ) ^ 2 *
        ∑ κ : (Fq n)ˣ, φ (ofU n κ) * starRingEnd ℂ ((1 : AddChar (Uq n) ℂ) (ofU n κ)) := by
    rw [← Nat.card_eq_fintype_card, card_Fq, Finset.mul_sum]
    refine Finset.sum_congr rfl fun κ _ => ?_
    rw [show (1 : AddChar (Uq n) ℂ) (ofU n κ) = 1 from rfl, map_one]
    push_cast; ring
  rw [hfull, orth]
  have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
  have hq0 : (2 ^ (2 * n + 1) : ℂ) ≠ 0 := pow_ne_zero _ two_ne_zero
  have hq10 := q_sub_one_ne_zero (n := n)
  split_ifs
  · push_cast [hq1]; field_simp
  · simp

/-- **`χ ⊥` every linear character of `B`** for a non-real irreducible `χ`: `χ` vanishes on `T^#`
and `Σ_{s ∈ S} χ(s) = 0`. -/
theorem linear_orth (hn : 1 ≤ n) {χ : G n → ℂ} (hχ : χ ∈ BlocksIrr (G n))
    (hnr : χ ≠ fun g => starRingEnd ℂ (χ g)) :
    (∀ κ : (Fq n)ˣ, κ ≠ 1 → χ (h n κ) = 0) ∧ ∑ a : Fq n, ∑ b : Fq n, χ (u n a b) = 0 := by
  have hχv : χ ∈ BlocksVChar (G n) := AddSubgroup.subset_closure hχ
  have hχb : (fun g => starRingEnd ℂ (χ g)) ∈ BlocksIrr (G n) :=
    CFSG.DirectProduct.star_comp_mem_blocksIrr hχ
  have h1irr : (fun _ : G n => (1 : ℂ)) ∈ BlocksIrr (G n) :=
    CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (1 : G n →* ℂ)
  have hχ1 : χ ≠ fun _ => 1 := by
    intro h; apply hnr; rw [h]; funext g; simp
  have hχb1 : (fun g => starRingEnd ℂ (χ g)) ≠ fun _ => 1 := by
    intro h; apply hnr; funext g
    have := congrFun h g
    have h2 : χ g = 1 := by rw [← Complex.conj_conj (χ g), this, map_one]
    rw [h2, map_one]
  -- `⟨Φ_φ, χ⟩ = 0`
  have hm : ∀ φ : AddChar (Uq n) ℂ, BlocksInnerProduct (Phi φ) χ = 0 := by
    intro φ
    obtain ⟨m, hm⟩ := bip_int (Phi_mem φ) hχv
    have hmb : BlocksInnerProduct (Phi φ) (fun g => starRingEnd ℂ (χ g)) = m := by
      have := bip_conj_conj (Phi φ) χ
      rw [show (fun x => starRingEnd ℂ (Phi φ x)) = Phi φ from funext (Phi_real hn φ), hm,
        map_intCast] at this
      exact this
    have hdist : (⟨χ, hχ⟩ : BlocksIrr (G n)) ≠ ⟨_, hχb⟩ := fun e => hnr (congrArg Subtype.val e)
    by_cases h1 : φ = 1
    · have hN : BlocksInnerProduct (Phi φ) (Phi φ) = ((2 : ℤ) : ℂ) := by
        rw [Phi_norm hn, ite_eq_left h1]; norm_num
      have h1' : BlocksInnerProduct (Phi φ) (fun _ => 1) = ((1 : ℤ) : ℂ) := by
        rw [Phi_inner_one, ite_eq_left h1]; norm_num
      have hb := bessel (Phi_mem φ) hN {⟨χ, hχ⟩, ⟨_, hχb⟩, ⟨_, h1irr⟩}
        (fun ψ => if (ψ : G n → ℂ) = (fun _ => 1) then 1 else m) (by
          intro ψ hψ
          simp only [Finset.mem_insert, Finset.mem_singleton] at hψ
          rcases hψ with rfl | rfl | rfl
          · simp only [hχ1, ↓reduceIte]; exact hm
          · simp only [hχb1, ↓reduceIte]; exact hmb
          · simp only [↓reduceIte]; exact h1')
      rw [Finset.sum_insert, Finset.sum_insert, Finset.sum_singleton] at hb
      · simp only [hχ1, hχb1, ↓reduceIte] at hb
        have : m = 0 := by nlinarith
        rw [hm, this, Int.cast_zero]
      · simp only [Finset.mem_singleton]
        intro e; exact hχb1 (congrArg Subtype.val e)
      · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
        exact ⟨hdist, fun e => hχ1 (congrArg Subtype.val e)⟩
    · have hN : BlocksInnerProduct (Phi φ) (Phi φ) = ((1 : ℤ) : ℂ) := by
        rw [Phi_norm hn, ite_eq_right h1]; norm_num
      have hb := bessel (Phi_mem φ) hN {⟨χ, hχ⟩, ⟨_, hχb⟩} (fun _ => m) (by
          intro ψ hψ
          simp only [Finset.mem_insert, Finset.mem_singleton] at hψ
          rcases hψ with rfl | rfl
          · exact hm
          · exact hmb)
      rw [Finset.sum_pair hdist] at hb
      have : m = 0 := by nlinarith
      rw [hm, this, Int.cast_zero]
  -- Frobenius and the sum over `B`
  set F : Uq n → ℂ := fun x =>
    ∑ a : Fq n, ∑ b : Fq n, starRingEnd ℂ (χ (h n ((ofU n).symm x) * u n a b)) with hFdef
  have hF : ∀ φ : AddChar (Uq n) ℂ, ∑ x : Uq n, φ x * F x = 0 := by
    intro φ
    have := hm φ
    rw [Phi, blocksInnerProduct_inducedFunction_left _ _ _
      (blocksVChar_isClassFunction hχv)] at this
    simp only [BlocksInnerProduct] at this
    rw [sum_B] at this
    have hc : (Nat.card ↥(B n) : ℂ)⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast Nat.card_pos.ne')
    have h0 := (mul_eq_zero.mp this).resolve_left hc
    simp only [lam_hu, Subgroup.coe_mul, coe_hB, coe_uB, ← Finset.mul_sum] at h0
    rw [sum_Uq, ← h0]
    refine Finset.sum_congr rfl fun κ _ => ?_
    simp only [hFdef, Equiv.symm_apply_apply]
  -- Fourier inversion
  have hzero : ∀ x₀ : Uq n, F x₀ = 0 := by
    intro x₀
    have hsum : ∑ φ : AddChar (Uq n) ℂ, φ (-x₀) * ∑ x : Uq n, φ x * F x = 0 :=
      Finset.sum_eq_zero fun φ _ => by rw [hF φ, mul_zero]
    have hswap : ∑ φ : AddChar (Uq n) ℂ, φ (-x₀) * ∑ x : Uq n, φ x * F x =
        ∑ x : Uq n, F x * ∑ φ : AddChar (Uq n) ℂ, φ (x - x₀) := by
      simp only [Finset.mul_sum]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun φ _ => ?_
      rw [sub_eq_add_neg, AddChar.map_add_eq_mul]; ring
    rw [hswap] at hsum
    simp only [AddChar.sum_apply_eq_ite, sub_eq_zero, mul_ite, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at hsum
    have hc : (Fintype.card (Uq n) : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    exact (mul_eq_zero.mp hsum).resolve_right hc
  constructor
  · intro κ hκ
    have := hzero (ofU n κ)
    simp only [hFdef, Equiv.symm_apply_apply] at this
    have e : ∀ a b : Fq n, starRingEnd ℂ (χ (h n κ * u n a b)) = starRingEnd ℂ (χ (h n κ)) := by
      intro a b
      obtain ⟨y, hy⟩ := exists_conj_hu hn hκ a b
      rw [← hy, blocksVChar_isClassFunction hχv]
    simp only [e, Finset.sum_const, Finset.card_univ, nsmul_eq_mul] at this
    have hc : (Fintype.card (Fq n) : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    have := (mul_eq_zero.mp ((mul_eq_zero.mp this).resolve_left hc)).resolve_left hc
    rw [← Complex.conj_conj (χ (h n κ)), this, map_zero]
  · have := hzero 0
    simp only [hFdef, show (ofU n).symm 0 = 1 from rfl, h_one, one_mul, ← map_sum] at this
    rw [← Complex.conj_conj (∑ a : Fq n, ∑ b : Fq n, χ (u n a b)), this, map_zero]

end CDCompact.SuzukiChar

end
