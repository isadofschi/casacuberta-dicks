/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Basic

/-!
# Monomial matrices in `SU₃(q)` for the identity form (characteristic `2`)

In the identity-form model `SUid σ 3` (vendored), the monomial matrices form the stabilizer of the
orthonormal frame `{⟨e₀⟩, ⟨e₁⟩, ⟨e₂⟩}`:

* `mon`: matrices with at most one nonzero entry per column; `colIdx A i` is the row of that entry;
* `monPerm : mon →* Equiv.Perm (Fin 3)` (the permutation of the frame), surjective in characteristic
  `2` (permutation matrices have determinant `±1 = 1`), with kernel the diagonal subgroup `dmon`;
* `card_dmon = (q+1)²`, `card_mon = 6 (q+1)²`;
* `card_mon_fix1 = 2 (q+1)²`: the elements fixing the line `⟨e₁⟩`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

/-- `SU₃(q)` for the identity form. -/
abbrev SUI (K : Type) [Field K] [Finite K] [CharP K 2] (k : ℕ) : Subgroup (GL (Fin 3) K) :=
  SUid (unitaryInvolution K 2 k) 3

/-- The matrix of an element of `SUI`. -/
abbrev um (A : SUI K k) : Matrix (Fin 3) (Fin 3) K := ((A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)

theorem um_mul (A B : SUI K k) : um (A * B) = um A * um B := rfl

theorem um_injective : Function.Injective (um (K := K) (k := k)) :=
  fun _ _ h => Subtype.ext (Units.ext h)

theorem um_mul_apply (A B : SUI K k) (i j : Fin 3) :
    um (A * B) i j = um A i 0 * um B 0 j + um A i 1 * um B 1 j + um A i 2 * um B 2 j := by
  rw [um_mul, Matrix.mul_apply, Fin.sum_univ_three]

/-- The orthonormality relations `Āᵀ A = 1`. -/
theorem uid_entry (A : SUI K k) (a b : Fin 3) :
    σ (um A 0 a) * um A 0 b + σ (um A 1 a) * um A 1 b + σ (um A 2 a) * um A 2 b =
      if a = b then 1 else 0 := by
  have h := congrFun (congrFun (mem_SUid.mp A.2).2 a) b
  rw [Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] at h
  simpa [conjTr] using h

theorem uid_entry_sum (A : SUI K k) (a b : Fin 3) :
    ∑ l, σ (um A l a) * um A l b = if a = b then 1 else 0 := by
  rw [Fin.sum_univ_three]; exact uid_entry A a b

/-- `A⁻¹ = Āᵀ`. -/
theorem um_inv (A : SUI K k) (i j : Fin 3) : um A⁻¹ i j = σ (um A j i) := by
  have h1 : um A⁻¹ = conjTr σ (um A) := by
    have hA : conjTr σ (um A) * um A = 1 := (mem_SUid.mp A.2).2
    have h2 : um A * um A⁻¹ = 1 := by rw [← um_mul, mul_inv_cancel]; rfl
    calc um A⁻¹ = (conjTr σ (um A) * um A) * um A⁻¹ := by rw [hA, Matrix.one_mul]
      _ = _ := by rw [Matrix.mul_assoc, h2, Matrix.mul_one]
  rw [h1]
  rfl

/-- Two distinct columns cannot both be supported at the same row. -/
theorem not_both_ne_zero (A : SUI K k) {a b j : Fin 3} (hab : a ≠ b)
    (ha : ∀ l, l ≠ j → um A l a = 0) (hb : ∀ l, l ≠ j → um A l b = 0) :
    um A j a = 0 ∨ um A j b = 0 := by
  have h := uid_entry_sum A a b
  rw [if_neg hab, Finset.sum_eq_single j (fun l _ hl => by rw [ha l hl, map_zero, zero_mul])
    (by simp)] at h
  rcases mul_eq_zero.mp h with h' | h'
  · left; exact (map_eq_zero_iff _ (RingEquiv.injective _)).mp h'
  · right; exact h'

theorem col_ne_zero (A : SUI K k) {a j : Fin 3} (ha : ∀ l, l ≠ j → um A l a = 0) :
    um A j a ≠ 0 := by
  intro h0
  have h := uid_entry_sum A a a
  rw [if_pos rfl, Finset.sum_eq_single j (fun l _ hl => by rw [ha l hl, map_zero, zero_mul])
    (by simp), h0, mul_zero] at h
  exact zero_ne_one h

variable (K k) in
/-- The monomial matrices of `SUI`: each column is supported at a single row. -/
def mon : Subgroup (SUI K k) where
  carrier := {A | ∀ i, ∃ j, ∀ l, l ≠ j → um A l i = 0}
  mul_mem' := by
    intro A B hA hB i
    obtain ⟨j, hj⟩ := hB i
    obtain ⟨j', hj'⟩ := hA j
    refine ⟨j', fun l hl => ?_⟩
    rw [um_mul, Matrix.mul_apply, Finset.sum_eq_single j (fun m _ hm => by rw [hj m hm, mul_zero])
      (by simp), hj' l hl, zero_mul]
  one_mem' := by
    intro i
    refine ⟨i, fun l hl => ?_⟩
    show (1 : Matrix (Fin 3) (Fin 3) K) l i = 0
    rw [Matrix.one_apply_ne hl]
  inv_mem' := by
    intro A hA i
    -- row `i` of `A` is supported at a single column
    by_cases h : ∃ m, um A i m ≠ 0
    · obtain ⟨m, hm⟩ := h
      refine ⟨m, fun l hl => ?_⟩
      rw [um_inv]
      obtain ⟨j, hj⟩ := hA l
      obtain ⟨j', hj'⟩ := hA m
      have hj'i : j' = i := by
        by_contra hne
        exact hm (hj' i (Ne.symm hne))
      rw [hj'i] at hj'
      by_cases hji : j = i
      · rw [hji] at hj
        rcases not_both_ne_zero A hl hj hj' with h1 | h1
        · rw [h1, map_zero]
        · exact absurd h1 hm
      · rw [hj i (Ne.symm hji), map_zero]
    · push_neg at h
      exact ⟨0, fun l _ => by rw [um_inv, h l, map_zero]⟩

theorem mem_mon {A : SUI K k} : A ∈ mon K k ↔ ∀ i, ∃ j, ∀ l, l ≠ j → um A l i = 0 := Iff.rfl

/-- The row carrying column `i` of a monomial matrix. -/
def colIdx (A : mon K k) (i : Fin 3) : Fin 3 := (A.2 i).choose

theorem colIdx_spec (A : mon K k) (i : Fin 3) : ∀ l, l ≠ colIdx A i → um A.1 l i = 0 :=
  (A.2 i).choose_spec

theorem colIdx_ne_zero (A : mon K k) (i : Fin 3) : um A.1 (colIdx A i) i ≠ 0 :=
  col_ne_zero A.1 (colIdx_spec A i)

theorem eq_colIdx (A : mon K k) {l i : Fin 3} (h : um A.1 l i ≠ 0) : l = colIdx A i := by
  by_contra hne
  exact h (colIdx_spec A i l hne)

theorem colIdx_injective (A : mon K k) : Function.Injective (colIdx A) := by
  intro a b hab
  by_contra hne
  rcases not_both_ne_zero A.1 hne (colIdx_spec A a) (hab ▸ colIdx_spec A b) with h | h
  · exact colIdx_ne_zero A a h
  · exact colIdx_ne_zero A b (hab ▸ h)

theorem colIdx_mul (A B : mon K k) (i : Fin 3) : colIdx (A * B) i = colIdx A (colIdx B i) := by
  symm
  apply eq_colIdx
  show um (A.1 * B.1) _ i ≠ 0
  rw [um_mul, Matrix.mul_apply, Finset.sum_eq_single (colIdx B i)
    (fun m _ hm => by rw [colIdx_spec B i m hm, mul_zero]) (by simp)]
  exact mul_ne_zero (colIdx_ne_zero A _) (colIdx_ne_zero B i)

/-- The permutation of the frame induced by a monomial matrix. -/
def monPerm : mon K k →* Equiv.Perm (Fin 3) where
  toFun A := Equiv.ofBijective (colIdx A) (Finite.injective_iff_bijective.mp (colIdx_injective A))
  map_one' := by
    refine Equiv.ext fun i => ?_
    simp only [Equiv.ofBijective_apply, Equiv.Perm.coe_one, id_eq]
    symm
    apply eq_colIdx
    show (1 : Matrix (Fin 3) (Fin 3) K) i i ≠ 0
    simp
  map_mul' A B := by
    refine Equiv.ext fun i => ?_
    simp only [Equiv.ofBijective_apply, Equiv.Perm.coe_mul, Function.comp_apply]
    rw [colIdx_mul]

theorem monPerm_apply (A : mon K k) (i : Fin 3) : monPerm A i = colIdx A i := rfl

variable (K k) in
/-- The diagonal subgroup of `SUI` (order `(q+1)²`). -/
def dmon : Subgroup (SUI K k) where
  carrier := {A | ∀ i j, i ≠ j → um A i j = 0}
  mul_mem' := by
    intro A B hA hB i j hij
    rw [um_mul, Matrix.mul_apply, Finset.sum_eq_single i (fun m _ hm => by rw [hA i m (Ne.symm hm),
      zero_mul]) (by simp), hB i j hij, mul_zero]
  one_mem' := fun i j hij => by
    show (1 : Matrix (Fin 3) (Fin 3) K) i j = 0
    rw [Matrix.one_apply_ne hij]
  inv_mem' := by
    intro A hA i j hij
    rw [um_inv, hA j i (Ne.symm hij), map_zero]

theorem dmon_le_mon : dmon K k ≤ mon K k := fun A hA i => ⟨i, fun l hl => hA l i hl⟩

theorem dmon_subgroupOf_eq_ker : (dmon K k).subgroupOf (mon K k) = (monPerm (K := K) (k := k)).ker := by
  ext A
  rw [Subgroup.mem_subgroupOf, MonoidHom.mem_ker]
  constructor
  · intro hA
    refine Equiv.ext fun i => ?_
    simp only [monPerm_apply, Equiv.Perm.coe_one, id_eq]
    symm
    by_contra hne
    exact colIdx_ne_zero A i (hA _ _ (Ne.symm hne))
  · intro h i j hij
    have hj : colIdx A j = j := by
      have := congrArg (fun s : Equiv.Perm (Fin 3) => s j) h
      simpa [monPerm_apply] using this
    have := colIdx_spec A j i
    rw [hj] at this
    exact this hij

/-- The permutation matrix of `s` (columns: `e_i ↦ e_{s i}`). -/
def permMat (s : Equiv.Perm (Fin 3)) : Matrix (Fin 3) (Fin 3) K :=
  Matrix.of fun l i => if l = s i then 1 else 0

theorem permMat_eq (s : Equiv.Perm (Fin 3)) : (permMat s : Matrix (Fin 3) (Fin 3) K) = (s⁻¹).permMatrix K := by
  ext l i
  simp only [permMat, Matrix.of_apply, Equiv.Perm.permMatrix, PEquiv.toMatrix_apply,
    Equiv.toPEquiv_apply, Option.mem_def, Option.some.injEq]
  by_cases h : l = s i
  · subst h; simp
  · rw [if_neg h, if_neg]
    intro h'
    apply h
    rw [← h']
    simp

theorem det_permMat (s : Equiv.Perm (Fin 3)) : (permMat s : Matrix (Fin 3) (Fin 3) K).det = 1 := by
  rw [permMat_eq, Matrix.det_permutation]
  rcases Int.units_eq_one_or (Equiv.Perm.sign s⁻¹) with h | h
  · rw [h]; simp
  · rw [h]; simp [CharTwo.neg_eq]

theorem permMat_mem (s : Equiv.Perm (Fin 3)) :
    ∃ A : SUI K k, um A = permMat s := by
  refine ⟨⟨Matrix.GeneralLinearGroup.mkOfDetNeZero (permMat s) (by rw [det_permMat]; exact one_ne_zero),
    mem_SUid.mpr ⟨det_permMat s, ?_⟩⟩, rfl⟩
  ext a b
  simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero, Matrix.mul_apply, conjTr,
    Matrix.transpose_apply, Matrix.map_apply, permMat, Matrix.of_apply, Matrix.one_apply]
  simp only [apply_ite σ, map_one, map_zero, ite_mul, one_mul, zero_mul]
  rw [Finset.sum_ite_eq']
  simp only [Finset.mem_univ, if_true]
  by_cases hab : a = b
  · subst hab; simp
  · rw [if_neg (fun h => hab (s.injective h)), if_neg hab]

theorem monPerm_surjective : Function.Surjective (monPerm (K := K) (k := k)) := by
  intro s
  obtain ⟨A, hA⟩ := permMat_mem (K := K) (k := k) s
  have hm : A ∈ mon K k := fun i => ⟨s i, fun l hl => by rw [hA]; simp [permMat, hl]⟩
  refine ⟨⟨A, hm⟩, ?_⟩
  refine Equiv.ext fun i => ?_
  rw [monPerm_apply]
  symm
  apply eq_colIdx
  show um A (s i) i ≠ 0
  rw [hA]; simp [permMat]

/-! ### Orders -/

variable (hF : Nat.card K = (2 ^ k) ^ 2)

theorem dmon_norm {A : SUI K k} (hA : A ∈ dmon K k) (i : Fin 3) : σ (um A i i) * um A i i = 1 := by
  have h := uid_entry_sum A i i
  rw [if_pos rfl, Finset.sum_eq_single i (fun l _ hl => by rw [hA l i hl, map_zero, zero_mul])
    (by simp)] at h
  exact h

theorem dmon_pow {A : SUI K k} (hA : A ∈ dmon K k) (i : Fin 3) : um A i i ^ (2 ^ k + 1) = 1 := by
  have h := dmon_norm hA i
  rwa [σ_pow, ← pow_succ] at h

theorem dmon_ne_zero {A : SUI K k} (hA : A ∈ dmon K k) (i : Fin 3) : um A i i ≠ 0 := by
  intro h0
  have := dmon_pow hA i
  rw [h0, zero_pow (by positivity)] at this
  exact zero_ne_one this

/-- The diagonal unitary matrix `diag(u, v, (uv)⁻¹)`. -/
def dmonMk (u v : Kˣ) (hu : u ^ (2 ^ k + 1) = 1) (hv : v ^ (2 ^ k + 1) = 1) : SUI K k :=
  ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero (Matrix.diagonal ![(u : K), v, ((u : K) * v)⁻¹])
    (by simp [Matrix.det_diagonal, Fin.prod_univ_three]), by
    have hu' : (u : K) ^ (2 ^ k + 1) = 1 := by rw [← Units.val_pow_eq_pow_val, hu, Units.val_one]
    have hv' : (v : K) ^ (2 ^ k + 1) = 1 := by rw [← Units.val_pow_eq_pow_val, hv, Units.val_one]
    refine mem_SUid.mpr ⟨?_, ?_⟩
    · simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero, Matrix.det_diagonal,
        Fin.prod_univ_three]
      simp
      field_simp
    · simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero]
      ext i j
      have e1 : σ (u : K) * u = 1 := by rw [σ_pow, ← pow_succ, hu']
      have e2 : σ (v : K) * v = 1 := by rw [σ_pow, ← pow_succ, hv']
      have e3 : σ ((u : K) * v)⁻¹ * ((u : K) * v)⁻¹ = 1 := by
        rw [σ_pow, ← pow_succ, inv_pow, mul_pow, hu', hv', mul_one, inv_one]
      have e4 : (iterateFrobenius K 2 k (v : K))⁻¹ * (iterateFrobenius K 2 k (u : K))⁻¹ *
          ((v : K)⁻¹ * (u : K)⁻¹) = 1 := by
        have e1' : iterateFrobenius K 2 k (u : K) * u = 1 := e1
        have e2' : iterateFrobenius K 2 k (v : K) * v = 1 := e2
        calc _ = (iterateFrobenius K 2 k (u : K) * u * (iterateFrobenius K 2 k (v : K) * v))⁻¹ := by
              ring
          _ = 1 := by rw [e1', e2', one_mul, inv_one]
      fin_cases i <;> fin_cases j <;>
        simp [conjTr, Matrix.mul_apply, Fin.sum_univ_three, Matrix.diagonal_apply] <;>
        first | exact e1 | exact e2 | exact e3 | exact e4 | skip⟩

include hF in
theorem card_dmon : Nat.card (dmon K k) = (2 ^ k + 1) ^ 2 := by
  let μ := rootsOfUnity (2 ^ k + 1) K
  let f : dmon K k → μ × μ := fun A =>
    (⟨Units.mk0 _ (dmon_ne_zero A.2 0), Units.ext (by simpa using dmon_pow A.2 0)⟩,
     ⟨Units.mk0 _ (dmon_ne_zero A.2 1), Units.ext (by simpa using dmon_pow A.2 1)⟩)
  have hf : Function.Bijective f := by
    constructor
    · intro A B hAB
      have h0 : um A.1 0 0 = um B.1 0 0 := congrArg (fun x : μ × μ => ((x.1 : Kˣ) : K)) hAB
      have h1 : um A.1 1 1 = um B.1 1 1 := congrArg (fun x : μ × μ => ((x.2 : Kˣ) : K)) hAB
      have dA := (mem_SUid.mp A.1.2).1
      have dB := (mem_SUid.mp B.1.2).1
      rw [det_three] at dA dB
      have hA := A.2
      have hB := B.2
      simp only [hA 0 1 (by decide), hA 0 2 (by decide), hA 1 0 (by decide), hA 1 2 (by decide),
        hA 2 0 (by decide), hA 2 1 (by decide), hB 0 1 (by decide), hB 0 2 (by decide),
        hB 1 0 (by decide), hB 1 2 (by decide), hB 2 0 (by decide), hB 2 1 (by decide),
        mul_zero, zero_mul, sub_zero, add_zero] at dA dB
      have h2 : um A.1 2 2 = um B.1 2 2 := by
        have hne : um A.1 0 0 * um A.1 1 1 ≠ 0 :=
          mul_ne_zero (dmon_ne_zero A.2 0) (dmon_ne_zero A.2 1)
        apply mul_left_cancel₀ hne
        rw [dA, h0, h1, dB]
      apply Subtype.ext; apply um_injective
      ext i j
      fin_cases i <;> fin_cases j <;>
        simp [h0, h1, h2, hA 0 1 (by decide), hA 0 2 (by decide), hA 1 0 (by decide),
          hA 1 2 (by decide), hA 2 0 (by decide), hA 2 1 (by decide), hB 0 1 (by decide),
          hB 0 2 (by decide), hB 1 0 (by decide), hB 1 2 (by decide), hB 2 0 (by decide),
          hB 2 1 (by decide)]
    · rintro ⟨u, v⟩
      refine ⟨⟨dmonMk u.1 v.1 u.2 v.2, fun i j hij => ?_⟩, ?_⟩
      · simp [dmonMk, um, Matrix.diagonal_apply_ne _ hij]
      · ext <;> simp [f, dmonMk, um]
  rw [Nat.card_congr (Equiv.ofBijective f hf), Nat.card_prod, card_rootsOfUnity hF, sq]
include hF in
theorem card_mon : Nat.card (mon K k) = 6 * (2 ^ k + 1) ^ 2 := by
  have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup (monPerm (K := K) (k := k)).ker
  rw [Nat.card_congr (QuotientGroup.quotientKerEquivOfSurjective _ monPerm_surjective).toEquiv,
    ← dmon_subgroupOf_eq_ker, Nat.card_congr (Subgroup.subgroupOfEquivOfLe dmon_le_mon).toEquiv,
    card_dmon hF, Nat.card_perm, Nat.card_fin] at h1
  rw [h1]
  rfl

end CDCompact.U3EvenConcrete
