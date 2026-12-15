/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.SubfieldOrders
import CDCompact.FiniteSimpleGroups.PSL2.Centralizers
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzMain
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# The `L₂(3^k)` side of the `L₂(3^k)` case

Let `𝔽` be a finite field with `r = 3^k` elements, `k ≥ 3` odd, `e = (r-1)/2`.

* `PSL2.L2Three.data` (on the `PSL₂` side): with `ι = upperRightHom`
  (the unipotent `U_T`), `h = diag(μ, μ⁻¹)` (`μ` a generator of `𝔽ˣ`), `λ = μ²`, `w` the Weyl
  element: `|λ| = |h| = e`, `h ι(x) h⁻¹ = ι(λ x)`, `w h w⁻¹ = h⁻¹`, `w² = 1`,
  `⟨U_T, U_T^w⟩ = PSL₂(𝔽)` (for `PSL₂(𝔽)` simple: the closure is normalized by `B = U_T⟨h⟩`
  and `w`, and `B` is maximal), and `C(h) ≤ ⟨h⟩` (`C(h) ≤ N(T) = T ∪ T w`, and `T w` inverts
  `h ≠ h⁻¹`).
* `PSL2.L2Three.exists_orderOf_eq_four` (case (b)): if `T ≅ L₂(3^k)` (`k` odd) is a subgroup of a
  finite group `G` with `C_G(T) = 1`, and an involution `j ∉ T` normalizes `T`, then `G` has an
  element of order `4`. Proof: `T⟨j⟩` has `T` of index `2`; `autPrimeIndexL2Sz` gives
  `T⟨j⟩ ≅ PGL₂(3^k)` (a field automorphism of prime order `r ∣ k` would have `r = 2`), and
  `[[1, 1], [-1, 1]]` has order `4` in `PGL₂(3^k)`.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2.L2Three

/-! ### The data of `PSL₂(3^k)` -/

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

lemma e_facts {k : ℕ} (hk : Odd k) (hk3 : 3 ≤ k) :
    2 * ((3 ^ k - 1) / 2) = 3 ^ k - 1 ∧ 13 ≤ (3 ^ k - 1) / 2 ∧ Odd ((3 ^ k - 1) / 2) ∧
      ¬ 3 ∣ (3 ^ k - 1) / 2 := by
  obtain ⟨t, rfl⟩ := hk
  have h27 : 27 ≤ 3 ^ (2 * t + 1) := by
    calc 27 = 3 ^ 3 := by norm_num
      _ ≤ 3 ^ (2 * t + 1) := Nat.pow_le_pow_right (by norm_num) hk3
  have h8 : 3 ^ (2 * t + 1) % 8 = 3 := by
    rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num
  have h3 : 3 ^ (2 * t + 1) % 3 = 0 := by rw [pow_succ, Nat.mul_mod_left]
  generalize 3 ^ (2 * t + 1) = N at h27 h8 h3 ⊢
  refine ⟨by omega, by omega, ?_, by omega⟩
  rw [Nat.odd_iff]; omega

/-- **The `PSL₂(3^k)` data.** -/
theorem data [CharP F 3] [IsSimpleGroup PSL(2, F)] {k : ℕ} (hk : Odd k) (hk3 : 3 ≤ k)
    (hF : Fintype.card F = 3 ^ k) :
    ∃ (lam : F) (h w : PSL(2, F)),
      orderOf lam = (3 ^ k - 1) / 2 ∧ orderOf h = (3 ^ k - 1) / 2 ∧
      (∀ x, h * upperRightHom x * h⁻¹ = upperRightHom (lam * x)) ∧
      w * h * w⁻¹ = h⁻¹ ∧ w * w = 1 ∧
      Subgroup.closure (Set.range (fun x : F => upperRightHom x) ∪
        Set.range (fun x : F => w * upperRightHom x * w⁻¹)) = ⊤ ∧
      (∀ j : PSL(2, F), j * h = h * j → j ∈ Subgroup.zpowers h) := by
  obtain ⟨he2, he13, -, -⟩ := e_facts hk hk3
  set e := (3 ^ k - 1) / 2 with he
  have hq4 : 4 ≤ Fintype.card F := by
    rw [hF]
    calc 4 ≤ 3 ^ 3 := by norm_num
      _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk3
  obtain ⟨μ, hμ⟩ := IsCyclic.exists_generator (α := Fˣ)
  have hμo : orderOf μ = 3 ^ k - 1 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hμ, Nat.card_eq_fintype_card, Fintype.card_units, hF]
  -- `λ = μ²`
  set lam : F := (μ : F) ^ 2
  have hlam : orderOf lam = e := by
    have : lam = ((μ ^ 2 : Fˣ) : F) := by simp [lam]
    rw [this, orderOf_units, orderOf_pow' _ (by norm_num), hμo]
    have : Nat.gcd (3 ^ k - 1) 2 = 2 := Nat.gcd_eq_right ⟨e, by omega⟩
    rw [this]
  set h := diagHom F μ
  have hconj : ∀ x, h * upperRightHom x * h⁻¹ = upperRightHom (lam * x) :=
    fun x => diagHom_conj_upperRightHom μ x
  -- `|h| = e`
  have hpow : ∀ n : ℕ, h ^ n = 1 → e ∣ n := by
    intro n hn
    have h1 := diagHom_conj_upperRightHom (F := F) (μ ^ n) 1
    rw [map_pow, show diagHom F μ = h from rfl, hn, one_mul, inv_one, mul_one, mul_one] at h1
    have h2 := (upperRightHom_injective' (F := F) h1).symm
    have h3 : μ ^ (2 * n) = 1 := by
      apply Units.ext
      rw [Units.val_pow_eq_pow_val, Units.val_one, pow_mul']
      simpa using h2
    have := orderOf_dvd_of_pow_eq_one h3
    rw [hμo] at this
    obtain ⟨c, hc⟩ := this
    refine ⟨c, ?_⟩
    rw [← he2, mul_assoc] at hc
    exact Nat.eq_of_mul_eq_mul_left (by norm_num) hc
  have hhe : h ^ e = 1 := by
    have hme : μ ^ e = -1 := by
      have hsq : (μ ^ e) * (μ ^ e) = 1 := by
        rw [← pow_add, ← two_mul, he2, ← hμo, pow_orderOf_eq_one]
      have hne : μ ^ e ≠ 1 := by
        intro h1
        have := orderOf_dvd_of_pow_eq_one h1
        rw [hμo] at this
        have := Nat.le_of_dvd (by omega) this
        omega
      have hsq' : ((μ ^ e : Fˣ) : F) * ((μ ^ e : Fˣ) : F) = 1 := by
        rw [← Units.val_mul, hsq, Units.val_one]
      rcases mul_self_eq_one_iff.mp hsq' with h1 | h1
      · exact absurd (Units.ext h1) hne
      · exact Units.ext (by simpa using h1)
    rw [show h ^ e = diagHom F (μ ^ e) by rw [map_pow], hme, diagHom_apply]
    rw [mk_eq_one_iff, mem_center_SL_iff]
    right
    ext i j
    fin_cases i <;> fin_cases j <;> simp [diagSL]
  have hho : orderOf h = e :=
    Nat.dvd_antisymm (orderOf_dvd_of_pow_eq_one hhe) (hpow _ (pow_orderOf_eq_one h))
  have hhT : h ∈ splitTorus F := by rw [splitTorus_eq_range]; exact ⟨μ, rfl⟩
  have hTz : Subgroup.zpowers h = splitTorus F := by
    have hle : Subgroup.zpowers h ≤ splitTorus F := (Subgroup.zpowers_le).mpr hhT
    refine Subgroup.eq_of_le_of_card_ge hle ?_
    rw [Nat.card_zpowers, hho]
    have hc := card_splitTorus (F := F)
    rw [hF, Nat.gcd_eq_left ⟨e, by omega⟩] at hc
    omega
  set w := weyl F
  have hw : w * h * w⁻¹ = h⁻¹ := weyl_conj_of_mem_splitTorus hhT
  have hww : w * w = 1 := weyl_mul_self
  have hwi : w⁻¹ = w := weyl_inv
  have hh1 : h ≠ 1 := by
    intro h1; rw [h1, orderOf_one] at hho; omega
  refine ⟨lam, h, w, hlam, hho, hconj, hw, hww, ?_, ?_⟩
  · -- generation
    set X : Set PSL(2, F) := Set.range (fun x : F => upperRightHom x) ∪
      Set.range (fun x : F => w * upperRightHom x * w⁻¹)
    set H := Subgroup.closure X
    have hlam0 : lam ≠ 0 := pow_ne_zero _ μ.ne_zero
    have hconj' : ∀ x, h⁻¹ * upperRightHom x * h⁻¹⁻¹ = upperRightHom (lam⁻¹ * x) := by
      intro x
      have := hconj (lam⁻¹ * x)
      rw [← mul_assoc, mul_inv_cancel₀ hlam0, one_mul] at this
      rw [← this]; group
    have hwh : h * w = w * h⁻¹ := by
      calc h * w = (w * h * w⁻¹)⁻¹ * w := by rw [hw, inv_inv]
        _ = w * h⁻¹ := by group
    have hwh' : h⁻¹ * w = w * h := by
      calc h⁻¹ * w = (w * h * w⁻¹) * w := by rw [hw]
        _ = w * h := by group
    have hUX : ∀ x, upperRightHom x ∈ H := fun x => Subgroup.subset_closure (Or.inl ⟨x, rfl⟩)
    have hVX : ∀ x, w * upperRightHom x * w⁻¹ ∈ H :=
      fun x => Subgroup.subset_closure (Or.inr ⟨x, rfl⟩)
    -- `h`, `h⁻¹`, `w` normalize `H`
    have hhN : h ∈ Subgroup.normalizer (H : Set PSL(2, F)) := by
      apply Subgroup.mem_normalizer_closure_of_conj_mem
      · rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
        · rw [hconj]; exact hUX _
        · have : h * (w * upperRightHom x * w⁻¹) * h⁻¹ =
              w * (h⁻¹ * upperRightHom x * h⁻¹⁻¹) * w⁻¹ := by
            rw [inv_inv]
            calc h * (w * upperRightHom x * w⁻¹) * h⁻¹ = (h * w) * upperRightHom x * (h * w)⁻¹ := by
                  group
              _ = (w * h⁻¹) * upperRightHom x * (w * h⁻¹)⁻¹ := by rw [hwh]
              _ = w * (h⁻¹ * upperRightHom x * h) * w⁻¹ := by group
          rw [this, hconj']; exact hVX _
      · simp_rw [show ∀ s, h⁻¹ * s * h = h⁻¹ * s * h⁻¹⁻¹ from fun s => by rw [inv_inv]]
        rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
        · rw [hconj']; exact hUX _
        · have : h⁻¹ * (w * upperRightHom x * w⁻¹) * h⁻¹⁻¹ =
              w * (h * upperRightHom x * h⁻¹) * w⁻¹ := by
            calc h⁻¹ * (w * upperRightHom x * w⁻¹) * h⁻¹⁻¹
                = (h⁻¹ * w) * upperRightHom x * (h⁻¹ * w)⁻¹ := by group
              _ = (w * h) * upperRightHom x * (w * h)⁻¹ := by rw [hwh']
              _ = w * (h * upperRightHom x * h⁻¹) * w⁻¹ := by group
          rw [this, hconj]; exact hVX _
    have hwN : w ∈ Subgroup.normalizer (H : Set PSL(2, F)) := by
      apply Subgroup.mem_normalizer_closure_of_conj_mem
      · rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
        · exact hVX x
        · have : w * (w * upperRightHom x * w⁻¹) * w⁻¹ = upperRightHom x := by
            rw [hwi, ← mul_assoc, ← mul_assoc, hww, one_mul, mul_assoc, hww, mul_one]
          rw [this]; exact hUX x
      · simp_rw [show ∀ s, w⁻¹ * s * w = w⁻¹ * s * w⁻¹⁻¹ from fun s => by rw [inv_inv]]
        rw [hwi]
        rintro _ (⟨x, rfl⟩ | ⟨x, rfl⟩)
        · exact hVX x
        · have : w * (w * upperRightHom x * w⁻¹) * w⁻¹ = upperRightHom x := by
            rw [hwi, ← mul_assoc, ← mul_assoc, hww, one_mul, mul_assoc, hww, mul_one]
          rw [this]; exact hUX x
    -- `B ≤ N(H)`
    have hBN : borel F ≤ Subgroup.normalizer (H : Set PSL(2, F)) := by
      rw [← unipotent_sup_splitTorus, ← hTz]
      refine sup_le ?_ ?_
      · rintro _ ⟨x, rfl⟩
        exact Subgroup.le_normalizer (hUX x.toAdd)
      · rw [Subgroup.zpowers_le]; exact hhN
    have hwB : w ∉ borel F := by
      intro hB
      have : w • (∞ : OnePoint F) = ∞ := hB
      rw [weyl_smul_infty] at this
      exact coe_ne_infty 0 this
    have hNtop : Subgroup.normalizer (H : Set PSL(2, F)) = ⊤ := by
      refine (isCoatom_borel (F := F)).2 _ (lt_of_le_of_ne hBN ?_)
      intro heq
      exact hwB (heq ▸ hwN)
    have hHn : H.Normal := Subgroup.normalizer_eq_top_iff.mp hNtop
    haveI := hHn
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal H with hb | ht
    · exfalso
      have h1 := hUX 1
      rw [hb, Subgroup.mem_bot] at h1
      have := upperRightHom_injective' (F := F) (h1.trans (AddChar.map_zero_eq_one _).symm)
      exact one_ne_zero this
    · exact ht
  · -- `C(h) ≤ ⟨h⟩`
    intro j hj
    have hjN : j ∈ Subgroup.normalizer ((splitTorus F : Subgroup PSL(2, F)) : Set PSL(2, F)) := by
      rw [← hTz, Subgroup.mem_normalizer_iff]
      have hcomm : ∀ i : ℤ, j * h ^ i * j⁻¹ = h ^ i := fun i => by
        rw [(Commute.zpow_right hj i).eq, mul_inv_cancel_right]
      intro n
      constructor
      · intro hn
        obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hn
        rw [hcomm]; exact Subgroup.zpow_mem_zpowers h i
      · intro hn
        obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp hn
        have : n = j⁻¹ * (j * n * j⁻¹) * j := by group
        rw [this, ← hi]
        have h2 : j⁻¹ * h ^ i * j = h ^ i := by
          have := hcomm i
          calc j⁻¹ * h ^ i * j = j⁻¹ * (j * h ^ i * j⁻¹) * j := by rw [this]
            _ = h ^ i := by group
        rw [h2]; exact Subgroup.zpow_mem_zpowers h i
    have hTb : splitTorus F ≠ ⊥ := by
      rw [← hTz]; intro hb
      exact hh1 (by simpa [hb] using Subgroup.mem_zpowers h)
    have hjM := normalizer_le_monomial hq4 le_rfl hTb hjN
    rcases (mem_monomial_iff' hq4).mp hjM with hjT | hjT
    · rw [← hTz] at hjT; exact hjT
    · exfalso
      rw [← hTz] at hjT
      obtain ⟨i, hi⟩ := hjT
      have hjw : j = h ^ i * w := by
        have : j * w * w = j := by rw [mul_assoc, hww, mul_one]
        rw [← this, ← hi]
      -- `j h j⁻¹ = h⁻¹`
      have h1 : j * h * j⁻¹ = h⁻¹ := by
        rw [hjw]
        calc h ^ i * w * h * (h ^ i * w)⁻¹ = h ^ i * (w * h * w⁻¹) * (h ^ i)⁻¹ := by group
          _ = h⁻¹ := by
            rw [hw]; group
      have h2 : j * h * j⁻¹ = h := by rw [hj, mul_inv_cancel_right]
      have h3 : h ^ 2 = 1 := by
        rw [h2] at h1
        rw [sq]; nth_rewrite 1 [h1]; exact inv_mul_cancel h
      have := orderOf_dvd_of_pow_eq_one h3
      rw [hho] at this
      have := Nat.le_of_dvd (by norm_num) this
      omega

/-! ### Case (b): an outer involution gives an element of order `4` -/

section PGL

variable {K : Type} [Field K] [CharP K 3]

/-- `[[1, 1], [-1, 1]]` has order `4` in `PGL₂(K)` (characteristic `3`). -/
theorem exists_orderOf_eq_four_PGL2 : ∃ x : CDCompact.PGL2 K, orderOf x = 4 := by
  have h2 : (2 : K) ≠ 0 := by
    intro h
    have := (CharP.cast_eq_zero_iff K 3 2).mp (by exact_mod_cast h)
    omega
  have hdet : Matrix.det !![(1 : K), 1; -1, 1] ≠ 0 := by
    rw [det_fin_two_of]; ring_nf; exact h2
  set A : GL (Fin 2) K := Matrix.GeneralLinearGroup.mkOfDetNeZero _ hdet
  have hA2 : ((A ^ 2 : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) = !![0, 2; -2, 0] := by
    rw [Units.val_pow_eq_pow_val, sq]
    simp only [A, Matrix.GeneralLinearGroup.mkOfDetNeZero, Matrix.unitOfDetInvertible,
      Matrix.GeneralLinearGroup.val_mk']
    rw [mul_fin_two]; ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring
  refine ⟨(A : CDCompact.PGL2 K), ?_⟩
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  refine orderOf_eq_prime_pow (p := 2) (n := 1) ?_ ?_
  · rw [pow_one, ← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff, Subgroup.mem_center_iff]
    intro hc
    have hdetB : Matrix.det !![(1 : K), 1; 0, 1] ≠ 0 := by rw [det_fin_two_of]; simp
    have := congrArg (fun g : GL (Fin 2) K => (g : Matrix (Fin 2) (Fin 2) K) 0 0)
      (hc (Matrix.GeneralLinearGroup.mkOfDetNeZero _ hdetB))
    simp only [Units.val_mul, hA2, Matrix.GeneralLinearGroup.mkOfDetNeZero,
      Matrix.GeneralLinearGroup.val_mk'] at this
    rw [mul_fin_two, mul_fin_two] at this
    simp at this
    exact h2 (by linear_combination this)
  · rw [← QuotientGroup.mk_pow, QuotientGroup.eq_one_iff, Subgroup.mem_center_iff]
    intro g
    apply Units.ext
    have h4 : ((A ^ 2 ^ (1 + 1) : GL (Fin 2) K) : Matrix (Fin 2) (Fin 2) K) =
        !![-4, 0; 0, -4] := by
      rw [show 2 ^ (1 + 1) = 2 + 2 by norm_num, pow_add, Units.val_mul, hA2, mul_fin_two]
      ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring
    rw [Units.val_mul, Units.val_mul, h4, Matrix.eta_fin_two (g : Matrix (Fin 2) (Fin 2) K),
      mul_fin_two, mul_fin_two]
    ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring

end PGL

section Outer

variable {G : Type} [Group G] [Finite G]

/-- `T ∪ T j` for an involution `j` normalizing `T`. -/
def extByInvol (T : Subgroup G) (j : G) (hj2 : j * j = 1)
    (hjT : ∀ t ∈ T, j * t * j⁻¹ ∈ T) : Subgroup G where
  carrier := {g | g ∈ T ∨ g * j ∈ T}
  one_mem' := Or.inl T.one_mem
  mul_mem' := by
    have hji : j⁻¹ = j := inv_eq_of_mul_eq_one_right hj2
    have hconj : ∀ t ∈ T, j⁻¹ * t * j ∈ T := fun t ht => by
      have := hjT t ht
      have e : j⁻¹ * t * j = j * t * j⁻¹ := by rw [hji]
      rwa [e]
    intro a b ha hb
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · exact Or.inl (T.mul_mem ha hb)
    · exact Or.inr (by rw [mul_assoc]; exact T.mul_mem ha hb)
    · right
      have : a * b * j = (a * j) * (j⁻¹ * b * j) := by group
      rw [this]
      exact T.mul_mem ha (hconj b hb)
    · left
      have : a * b = (a * j) * (j⁻¹ * (b * j) * j⁻¹) := by group
      have e : j⁻¹ * (b * j) * j⁻¹ = j * (b * j) * j⁻¹ := by rw [hji]
      rw [this, e]
      exact T.mul_mem ha (hjT _ hb)
  inv_mem' := by
    have hji : j⁻¹ = j := inv_eq_of_mul_eq_one_right hj2
    intro a ha
    rcases ha with ha | ha
    · exact Or.inl (T.inv_mem ha)
    · right
      have : a⁻¹ * j = j * (a * j)⁻¹ * j⁻¹ := by
        calc a⁻¹ * j = a⁻¹ * j⁻¹ := by rw [hji]
          _ = j * (a * j)⁻¹ * j⁻¹ := by group
      rw [this]
      exact hjT _ (T.inv_mem ha)

theorem exists_orderOf_eq_four {k : ℕ} (hk : Odd k) (hk3 : 3 ≤ k) (T : Subgroup G)
    (φ : T ≃* PSL(2, GaloisField 3 k))
    (hC : Subgroup.centralizer (T : Set G) = ⊥) (j : G)
    (hjT : ∀ t ∈ T, j * t * j⁻¹ ∈ T) (hj : j ∉ T) (hj2 : j * j = 1) :
    ∃ x : G, orderOf x = 4 := by
  classical
  have hji : j⁻¹ = j := inv_eq_of_mul_eq_one_right hj2
  set N := extByInvol T j hj2 hjT
  have hTN : T ≤ N := fun t ht => Or.inl ht
  have hjN : j ∈ N := Or.inr (by rw [hj2]; exact T.one_mem)
  set L := T.subgroupOf N
  haveI hLn : L.Normal := by
    constructor
    intro n hn g
    rw [Subgroup.mem_subgroupOf] at hn ⊢
    rcases g.2 with hg | hg
    · simpa using T.mul_mem (T.mul_mem hg hn) (T.inv_mem hg)
    · have : ((g * n * g⁻¹ : N) : G) =
          ((g : G) * j) * (j⁻¹ * (n : G) * j) * ((g : G) * j)⁻¹ := by
        simp only [Subgroup.coe_mul, Subgroup.coe_inv]; group
      have e : j⁻¹ * (n : G) * j = j * (n : G) * j⁻¹ := by rw [hji]
      rw [this, e]
      exact T.mul_mem (T.mul_mem hg (hjT _ hn)) (T.inv_mem hg)
  have hCL : Subgroup.centralizer (L : Set N) = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    have : (x : G) ∈ Subgroup.centralizer (T : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro t ht
      have := Subgroup.mem_centralizer_iff.mp hx ⟨t, hTN ht⟩ (by
        show (⟨t, hTN ht⟩ : N) ∈ L
        rw [Subgroup.mem_subgroupOf]; exact ht)
      exact congrArg Subtype.val this
    rw [hC, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.mpr (Subtype.ext this)
  have hidx : L.index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨j, hjN⟩, fun b => ?_⟩
    simp only [L, Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    rcases b.2 with hb | hb
    · refine Or.inr ⟨hb, fun hbj => hj ?_⟩
      have := T.mul_mem (T.inv_mem hb) hbj
      rwa [inv_mul_cancel_left] at this
    · exact Or.inl ⟨hb, fun hb' => hj (by
        have := T.mul_mem (T.inv_mem hb') hb
        rwa [inv_mul_cancel_left] at this)⟩
  have hφL : Nonempty (L ≃* PSL(2, GaloisField 3 k)) := ⟨(Subgroup.subgroupOfEquivOfLe hTN).trans φ⟩
  have h4 : 4 ≤ 3 ^ k := by
    calc 4 ≤ 3 ^ 3 := by norm_num
      _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk3
  have h8 : 3 ^ k % 8 = 3 := by
    obtain ⟨t, rfl⟩ := hk
    rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num
  have hrel : (L.relIndex ⊤).Prime := by
    rw [Subgroup.relIndex_top_right, hidx]; exact Nat.prime_two
  rcases (CDCompact.AutPrimeIndex.autPrimeIndexL2Sz N L hCL).1 3 k h4 hφL (Or.inr (Or.inl h8)) ⊤
    le_top hrel with ⟨-, ⟨ψ⟩⟩ | ⟨D, hD⟩
  · obtain ⟨x, hx⟩ := exists_orderOf_eq_four_PGL2 (K := GaloisField 3 k)
    refine ⟨(((ψ.symm x : (⊤ : Subgroup N)) : N) : G), ?_⟩
    rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe,
      MulEquiv.orderOf_eq ψ.symm x, hx]
  · exfalso
    haveI := D.L_normal
    have hinj : Function.Injective ((QuotientGroup.mk' D.L).comp D.A.subtype) := by
      rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
      intro a ha
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply, QuotientGroup.mk'_apply,
        QuotientGroup.eq_one_iff] at ha
      have : (a : (⊤ : Subgroup N)) ∈ D.L ⊓ D.A := ⟨ha, a.2⟩
      rw [D.L_inf_A, Subgroup.mem_bot] at this
      exact Subgroup.mem_bot.mpr (Subtype.ext this)
    have hle := Nat.card_le_card_of_injective _ hinj
    rw [D.card_A, ← Subgroup.index_eq_card, hD] at hle
    have hidx' : (L.subgroupOf ⊤).index = 2 := by
      rw [← Subgroup.relIndex, Subgroup.relIndex_top_right, hidx]
    rw [hidx'] at hle
    have hr2 : D.r = 2 := le_antisymm hle D.r_prime.two_le
    have := D.r_dvd
    rw [hr2] at this
    exact (Nat.not_even_iff_odd.mpr hk) (even_iff_two_dvd.mpr this)

end Outer

end PSL2.L2Three
