/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.SL2.Char.Induced

/-!
# The faithful character `η = Ind_{ZU} λ − Ind_{N'} λ₁` of degree `(q − 1)/2` of `SL₂(q)`

`q ≡ 1 mod 4` (`Setup F`). Put `η = A − J` (`Induced.lean`). Then
* `η(1) = (q² − 1)/2 − q(q − 1)/2 = (q − 1)/2`, `η(−g) = −η(g)`;
* `η(unip t) = ½ S(t)` for **every** `t ∈ F`, `S(t) = Σ_{a ∈ F^×} ψ(t a²)` (`S(0) = q − 1`);
* `η(t) = −λ₁(t)` on `T' ∖ {±1}`, and `η = 0` on `N' ∖ T'`.

**Norm** (`eta_norm`), by Frobenius reciprocity only:
`⟨η, η⟩ = ⟨λ, η|_{ZU}⟩_{ZU} − ⟨λ₁, η|_{N'}⟩_{N'}`; the first is
`(2q)⁻¹ · 2 Σ_t ψ(t) conj S(t)/2 · 2 = (2q)⁻¹ · 2 Σ_{a ∈ F^×} Σ_t ψ(t(1 − a²)) = (2q)⁻¹ · 2q = 1`,
the second is `|N'|⁻¹ ((q−1)/2 + (q−1)/2 − (q + 1 − 2)) = 0`. Hence `η` is irreducible
(`eta_mem_blocksIrr`). The same computation gives `Σ_{ZU} |η|² = ½ Σ_{a,b} Σ_t ψ(t(a² − b²)) =
q(q − 1)` (`sum_zuSL_eta`).

**Values by element orders** (through the vendored classification `conj_cases` of `PSL₂(q)`,
lifted to `SL₂`): `η = 0` on `g ≠ ±1` of order dividing `q − 1`; `η = −1` on `g ≠ 1` of odd order
dividing `q + 1`; `η = 1` on elements of even order `≠ 2` dividing `q + 1` (such `g` is conjugate
into `T'`; `λ₁(t) = ±1`, and `λ₁(t) = −1` iff the order of `t` is even, since `t^{d/2} = −1` with
`d/2` odd).
-/

open Matrix CFSG CFSG.PSL2Table CFSG.TwoRankLowerBound.Helpers
open scoped MatrixGroups

namespace CDCompact.SL2Char

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-- `η = A − J`. -/
noncomputable def eta (S : Setup F) : SL(2, F) → ℂ := indA S - indJ S

theorem eta_apply (S : Setup F) (g : SL(2, F)) : eta S g = indA S g - indJ S g := rfl

theorem eta_mem_blocksVChar (S : Setup F) : eta S ∈ BlocksVChar SL(2, F) :=
  (BlocksVChar SL(2, F)).sub_mem (indA_mem_blocksVChar S) (indJ_mem_blocksVChar S)

theorem eta_conj (S : Setup F) (g k : SL(2, F)) : eta S (k⁻¹ * g * k) = eta S g := by
  have := blocksVChar_isClassFunction (eta_mem_blocksVChar S) g k⁻¹
  rwa [inv_inv] at this

theorem eta_one (S : Setup F) : eta S 1 = ((Fintype.card F : ℂ) - 1) / 2 := by
  rw [eta_apply, indA_one, indJ_one]; ring

theorem eta_neg (S : Setup F) (g : SL(2, F)) : eta S (-g) = -eta S g := by
  rw [eta_apply, eta_apply, indA_neg, indJ_neg]; ring

theorem eta_neg_one (S : Setup F) : eta S (-1) = -(((Fintype.card F : ℂ) - 1) / 2) := by
  rw [eta_neg, eta_one]

theorem indJ_unip (S : Setup F) {t : F} (ht : t ≠ 0) : indJ S (unip t) = 0 := by
  apply indJ_eq_zero
  intro k hk
  have h1 := Subgroup.orderOf_dvd_natCard (nN S.ν) hk
  rw [EvenChar.orderOf_conj', card_nN S.hF S.hν S.hι] at h1
  have h2 := orderOf_dvd_of_pow_eq_one (pow_two_p_unip S t).1
  rcases eq_one_or_neg_one_of_orderOf_dvd_two S.h2 (S.cop_p _ h2 h1) with h | h
  · exact (unip_ne_pm_one ht).1 h
  · exact (unip_ne_pm_one ht).2.1 h

theorem quadSum_zero (ψ : AddChar F ℂ) : quadSum ψ 0 = (Fintype.card F : ℂ) - 1 := by
  simp [quadSum, Fintype.card_units, Nat.cast_sub Fintype.card_pos]

/-- **`η(unip t) = ½ S(t)`** for all `t`. -/
theorem eta_unip (S : Setup F) (t : F) : eta S (unip t) = quadSum S.ψ t / 2 := by
  by_cases ht : t = 0
  · subst ht; rw [unip_zero, eta_one, quadSum_zero]
  · rw [eta_apply, indA_unip S ht, indJ_unip S ht, sub_zero]

/-- `η` vanishes on `N' ∖ T'`. -/
theorem eta_of_type2 (S : Setup F) {y : SL(2, F)} (hy : y ∈ nN S.ν) (hyT : y ∉ nonsplitSL S.ν) :
    eta S y = 0 := by
  have h2 := type2_of_mem_nN hy hyT
  have hyy := type2_mul_self h2
  rw [eta_apply, indJ_of_type2 S h2, sub_zero]
  apply indA_eq_zero
  intro hd
  have h4 : orderOf y ∣ 4 := orderOf_dvd_of_pow_eq_one (by
    rw [show (4 : ℕ) = 2 * 2 by norm_num, pow_mul, sq y, hyy]; simp)
  have := S.cop_four _ h4 hd
  have hy2 : y * y = 1 := by rw [← sq]; exact orderOf_dvd_iff_pow_eq_one.mp this
  rw [hyy] at hy2
  exact neg_one_ne_one_SL S.h2 hy2

theorem orderOf_dvd_of_mem_nonsplitSL (S : Setup F) {t : SL(2, F)} (ht : t ∈ nonsplitSL S.ν) :
    orderOf t ∣ Fintype.card F + 1 := by
  have := Subgroup.orderOf_dvd_natCard (nonsplitSL S.ν) ht
  rwa [card_nonsplitSL S.hF S.hν] at this

/-- `η(t) = −λ₁(t)` on `T' ∖ {±1}`. -/
theorem eta_of_mem (S : Setup F) {t : SL(2, F)} (ht : t ∈ nonsplitSL S.ν) (ht1 : t ≠ 1)
    (ht2 : t ≠ -1) : eta S t = -lamS S ⟨t, nonsplitSL_le_nN _ ht⟩ := by
  rw [eta_apply, indJ_of_mem S ht ht1 ht2, indA_eq_zero S, zero_sub]
  intro hd
  rcases eq_one_or_neg_one_of_orderOf_dvd_two S.h2
    (S.cop_add _ (orderOf_dvd_of_mem_nonsplitSL S ht) hd) with h | h
  · exact ht1 h
  · exact ht2 h

/-! ### Norm and irreducibility -/

theorem card_units_sq_eq (h2 : (2 : F) ≠ 0) (c : Fˣ) :
    (Finset.univ.filter (fun b : Fˣ => (b : F) ^ 2 = (c : F) ^ 2)).card = 2 := by
  have hne : c ≠ -c := by
    intro h
    have h' := congrArg (fun u : Fˣ => (u : F)) h
    simp only [Units.val_neg] at h'
    have : (2 : F) * c = 0 := by linear_combination h'
    exact c.ne_zero ((mul_eq_zero.mp this).resolve_left h2)
  rw [Finset.card_eq_two]
  refine ⟨c, -c, hne, ?_⟩
  ext b
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert,
    Finset.mem_singleton]
  constructor
  · intro h
    rcases sq_eq_sq_iff_eq_or_eq_neg.mp h with h | h
    · exact Or.inl (Units.ext h)
    · exact Or.inr (Units.ext (by simpa using h))
  · rintro (rfl | rfl) <;> simp

theorem sum_addChar_mul (S : Setup F) (s : F) :
    ∑ t : F, S.ψ (t * s) = if s = 0 then (Fintype.card F : ℂ) else 0 := by
  rw [AddChar.sum_mulShift s S.hψ]; split_ifs <;> simp

theorem conj_quadSum (ψ : AddChar F ℂ) (t : F) :
    starRingEnd ℂ (quadSum ψ t) = ∑ a : Fˣ, ψ (-(t * (a : F) ^ 2)) := by
  rw [quadSum, map_sum]
  exact Finset.sum_congr rfl (fun a _ => (AddChar.map_neg_eq_conj ψ _).symm)

/-- `Σ_t ψ(t) conj S(t) = 2q`. -/
theorem sum_psi_conj_quadSum (S : Setup F) :
    ∑ t : F, S.ψ t * starRingEnd ℂ (quadSum S.ψ t) = 2 * Fintype.card F := by
  simp only [conj_quadSum, Finset.mul_sum]
  rw [Finset.sum_comm]
  have : ∀ a : Fˣ, ∑ t : F, S.ψ t * S.ψ (-(t * (a : F) ^ 2)) =
      if (1 : F) - (a : F) ^ 2 = 0 then (Fintype.card F : ℂ) else 0 := by
    intro a
    rw [← sum_addChar_mul S]
    refine Finset.sum_congr rfl (fun t _ => ?_)
    rw [← AddChar.map_add_eq_mul]; congr 1; ring
  rw [Finset.sum_congr rfl (fun a _ => this a), ← Finset.sum_filter, Finset.sum_const,
    nsmul_eq_mul]
  have hf : Finset.univ.filter (fun a : Fˣ => (1 : F) - (a : F) ^ 2 = 0) =
      Finset.univ.filter (fun b : Fˣ => (b : F) ^ 2 = ((1 : Fˣ) : F) ^ 2) := by
    apply Finset.filter_congr
    intro a _
    simp only [Units.val_one, one_pow]
    constructor <;> intro h <;> linear_combination -h
  rw [hf, card_units_sq_eq S.h2]
  push_cast; ring

theorem conj_eta_unip (S : Setup F) (t : F) :
    starRingEnd ℂ (eta S (unip t)) = starRingEnd ℂ (quadSum S.ψ t) / 2 := by
  rw [eta_unip, map_div₀, map_ofNat]

open scoped Classical in
/-- `⟨λ, η|_{ZU}⟩ = 1`. -/
theorem bip_zu (S : Setup F) :
    BlocksInnerProduct (fun x : zuSL F => zuChar S.h2 S.ψ x) (fun x : zuSL F => eta S x) = 1 := by
  let f : SL(2, F) → ℂ := fun g =>
    (if h : g ∈ zuSL F then zuChar S.h2 S.ψ ⟨g, h⟩ else 0) * starRingEnd ℂ (eta S g)
  have hsum : ∑ x : zuSL F, zuChar S.h2 S.ψ x * starRingEnd ℂ (eta S x) =
      2 * Fintype.card F := by
    rw [Finset.sum_congr rfl (fun x _ => (show zuChar S.h2 S.ψ x * starRingEnd ℂ (eta S x) =
      f x by simp only [f, dif_pos x.2])), sum_zuSL S.h2 f]
    have h1 : ∀ t, f (unip t) = S.ψ t * (starRingEnd ℂ (quadSum S.ψ t) / 2) := by
      intro t
      simp only [f, dif_pos (unip_mem_zuSL t), zuChar_unip, conj_eta_unip]
    have h2 : ∀ t, f (-unip t) = S.ψ t * (starRingEnd ℂ (quadSum S.ψ t) / 2) := by
      intro t
      simp only [f, dif_pos (neg_mem_zuSL (unip_mem_zuSL t)), zuChar_neg_unip, eta_neg, map_neg,
        conj_eta_unip]
      ring
    simp only [h1, h2, ← Finset.sum_add_distrib]
    rw [← sum_psi_conj_quadSum S]
    exact Finset.sum_congr rfl (fun t _ => by ring)
  simp only [BlocksInnerProduct]
  rw [hsum, card_zuSL S.h2, Nat.card_eq_fintype_card]
  have hq : (Fintype.card F : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  push_cast
  field_simp

theorem conj_lamS_of_mem (S : Setup F) (n : nN S.ν) (hn : (n : SL(2, F)) ∈ nonsplitSL S.ν) :
    starRingEnd ℂ (lamS S n) = lamS S n := by
  rcases lam1_of_mem S.hF S.h4 S.hν S.hι n hn with h | h <;> rw [h] <;> simp

theorem card_filter_nonsplitSL (S : Setup F) [Fintype (nN S.ν)] [DecidablePred (fun n : nN S.ν => (n : SL(2, F)) ∈ nonsplitSL S.ν)] :
    (Finset.univ.filter (fun n : nN S.ν => (n : SL(2, F)) ∈ nonsplitSL S.ν)).card =
      Fintype.card F + 1 := by
  rw [← Fintype.card_subtype, ← Nat.card_eq_fintype_card, ← card_nonsplitSL S.hF S.hν]
  exact Nat.card_congr
    { toFun := fun n => ⟨n.1.1, n.2⟩
      invFun := fun t => ⟨⟨t.1, nonsplitSL_le_nN _ t.2⟩, t.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }

open scoped Classical in
/-- `⟨λ₁, η|_{N'}⟩ = 0`. -/
theorem bip_nN (S : Setup F) :
    BlocksInnerProduct (fun x : nN S.ν => lamS S x) (fun x : nN S.ν => eta S x) = 0 := by
  set c : ℂ := ((Fintype.card F : ℂ) + 1) / 2
  let n1 : nN S.ν := ⟨-1, nonsplitSL_le_nN _ (neg_one_mem_nonsplitSL _)⟩
  have hn1 : (n1 : SL(2, F)) ≠ 1 := neg_one_ne_one_SL S.h2
  have hpt : ∀ n : nN S.ν, lamS S n * starRingEnd ℂ (eta S n) =
      (if (n : SL(2, F)) ∈ nonsplitSL S.ν then -1 else 0) + (if n = 1 then c else 0) +
        (if n = n1 then c else 0) := by
    intro n
    by_cases hT : (n : SL(2, F)) ∈ nonsplitSL S.ν
    · rw [if_pos hT]
      by_cases h1 : n = 1
      · subst h1
        rw [if_pos rfl, if_neg (fun h => hn1 (congrArg Subtype.val h).symm)]
        simp only [OneMemClass.coe_one, map_one, eta_one, c, one_mul, map_div₀, map_sub,
          Complex.conj_natCast, map_one, map_ofNat]
        ring
      · by_cases h2 : n = n1
        · subst h2
          rw [if_neg (fun h => hn1 (congrArg Subtype.val h)), if_pos rfl]
          have : lamS S n1 = -1 := lam1_neg_one S.hF S.h4 S.hν S.hι
          simp only [this, n1, eta_neg_one, c, map_neg, map_div₀, map_sub,
            Complex.conj_natCast, map_one, map_ofNat]
          ring
        · rw [if_neg h1, if_neg h2]
          have h1' : (n : SL(2, F)) ≠ 1 := fun h => h1 (Subtype.ext h)
          have h2' : (n : SL(2, F)) ≠ -1 := fun h => h2 (Subtype.ext h)
          rw [eta_of_mem S hT h1' h2', map_neg]
          have e : (⟨(n : SL(2, F)), nonsplitSL_le_nN _ hT⟩ : nN S.ν) = n := rfl
          rw [e, conj_lamS_of_mem S n hT]
          have := lamS_sq_of_mem S n hT
          linear_combination -this
    · rw [if_neg hT, if_neg (fun h => hT (by rw [h]; exact (nonsplitSL S.ν).one_mem)),
        if_neg (fun h => hT (by rw [h]; exact neg_one_mem_nonsplitSL _)),
        eta_of_type2 S n.2 hT]
      simp
  simp only [BlocksInnerProduct]
  rw [Finset.sum_congr rfl (fun n _ => hpt n), Finset.sum_add_distrib, Finset.sum_add_distrib,
    Finset.sum_ite_eq', Finset.sum_ite_eq', if_pos (Finset.mem_univ _),
    if_pos (Finset.mem_univ _), Finset.sum_ite, Finset.sum_const_zero, add_zero,
    Finset.sum_const, card_filter_nonsplitSL S]
  simp only [c, nsmul_eq_mul]
  push_cast
  ring

open scoped Classical in
/-- **`⟨η, η⟩ = 1`.** -/
theorem eta_norm (S : Setup F) : BlocksInnerProduct (eta S) (eta S) = 1 := by
  have hcl := blocksVChar_isClassFunction (eta_mem_blocksVChar S)
  calc BlocksInnerProduct (eta S) (eta S)
      = BlocksInnerProduct (indA S - indJ S) (eta S) := rfl
    _ = 1 := by
      rw [EvenChar.blocksInnerProduct_sub_left']
      unfold indA indJ
      rw [blocksInnerProduct_inducedFunction_left _ _ _ hcl,
        blocksInnerProduct_inducedFunction_left _ _ _ hcl, bip_zu S, bip_nN S, sub_zero]

/-- **`η` is an irreducible character** of degree `(q − 1)/2`. -/
theorem eta_mem_blocksIrr (S : Setup F) : eta S ∈ BlocksIrr SL(2, F) := by
  classical
  obtain ⟨χ, h | h⟩ := blocksVChar_norm_one_signed_irreducible (eta_mem_blocksVChar S)
    (eta_norm S)
  · rw [h]; exact χ.2
  · exfalso
    have h1 := congrFun h 1
    rw [eta_one, Pi.neg_apply] at h1
    obtain ⟨V, _, _, _, ρ, -, hρ⟩ := χ.2
    rw [← hρ, Representation.char_one] at h1
    have h2 : ((Fintype.card F + 2 * Module.finrank ℂ V : ℕ) : ℂ) = ((1 : ℕ) : ℂ) := by
      push_cast; linear_combination 2 * h1
    have h3 : Fintype.card F + 2 * Module.finrank ℂ V = 1 := by exact_mod_cast h2
    have := S.hq5
    omega

/-- `Σ_{ZU} |η|² = q(q − 1)`. -/
theorem sum_zuSL_eta (S : Setup F) [Fintype (zuSL F)] :
    ∑ x : zuSL F, eta S x * starRingEnd ℂ (eta S x) =
      (Fintype.card F : ℂ) * ((Fintype.card F : ℂ) - 1) := by
  rw [sum_zuSL S.h2 (fun g => eta S g * starRingEnd ℂ (eta S g))]
  simp only [eta_neg, map_neg, neg_mul_neg, eta_unip, map_div₀, map_ofNat]
  have key : ∑ t : F, quadSum S.ψ t * starRingEnd ℂ (quadSum S.ψ t) =
      2 * Fintype.card F * ((Fintype.card F : ℂ) - 1) := by
    simp only [conj_quadSum]
    unfold quadSum
    simp only [Finset.sum_mul, Finset.mul_sum]
    have : ∀ b : Fˣ, ∑ t : F, ∑ a : Fˣ, S.ψ (t * (a : F) ^ 2) * S.ψ (-(t * (b : F) ^ 2)) =
        ∑ a : Fˣ, if (a : F) ^ 2 = (b : F) ^ 2 then (Fintype.card F : ℂ) else 0 := by
      intro b
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl (fun a _ => ?_)
      rw [show (if (a : F) ^ 2 = (b : F) ^ 2 then (Fintype.card F : ℂ) else 0) =
          if (a : F) ^ 2 - (b : F) ^ 2 = 0 then (Fintype.card F : ℂ) else 0 by
        congr 1; apply propext; constructor <;> intro h <;> linear_combination h,
        ← sum_addChar_mul S]
      refine Finset.sum_congr rfl (fun t _ => ?_)
      rw [← AddChar.map_add_eq_mul]; congr 1; ring
    rw [Finset.sum_comm, Finset.sum_congr rfl (fun b _ => this b)]
    simp only [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, card_units_sq_eq S.h2]
    rw [Finset.card_univ, Fintype.card_units, Nat.cast_sub Fintype.card_pos]
    push_cast; ring
  rw [← Finset.sum_add_distrib]
  have : ∀ t : F, quadSum S.ψ t / 2 * (starRingEnd ℂ (quadSum S.ψ t) / 2) +
      quadSum S.ψ t / 2 * (starRingEnd ℂ (quadSum S.ψ t) / 2) =
      quadSum S.ψ t * starRingEnd ℂ (quadSum S.ψ t) / 2 := fun t => by ring
  rw [Finset.sum_congr rfl (fun t _ => this t), ← Finset.sum_div, key]
  ring

end CDCompact.SL2Char
