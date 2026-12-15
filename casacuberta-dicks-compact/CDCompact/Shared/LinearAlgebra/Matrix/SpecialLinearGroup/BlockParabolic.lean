/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.Nilpotent
import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection

/-!
# Maximal block parabolics of `SL_n`

For a set `S` of coordinates put `P = diag(1_S)`, `Q = diag(1_{Sᶜ}) = 1 - P`. Then
* `blockUnipotent P Q = {g | Q g = Q, g P = P}` is the unipotent radical of the stabilizer of
  `W_S = span{e_i | i ∈ S}` (matrices `1 + N` with `N` supported on `S × Sᶜ`); it is
  **abelian** (`blockUnipotent_comm`, using only `P + Q = 1`);
* `blockLevi P Q = {g | P g = g P, Q g = g Q}` (block diagonal matrices) normalizes
  `blockUnipotent P Q` and `blockUnipotent Q P` (the opposite radical);
* a transvection `E_{ij}(c)` lies in `blockUnipotent` for `i ∈ S`, `j ∉ S`, and in `blockLevi`
  if `i, j` are on the same side;
* if `S` and `Sᶜ` are nonempty, `blockUnipotent P Q ⊔ blockUnipotent Q P = ⊤` over a field
  (all transvections lie in it, by the commutator relation `⁅E_{ik}, E_{kj}⁆ = E_{ij}`).

The general versions only use matrices `P, Q`; `indicatorDiag S` provides the concrete ones.
-/

open Matrix

namespace Matrix.SpecialLinearGroup

variable {ι K : Type*} [Fintype ι] [DecidableEq ι] [CommRing K]

/-- `{g ∈ SL | Q g = Q ∧ g P = P}`. For `P = diag(1_S)`, `Q = diag(1_{Sᶜ})` this is the unipotent
radical of the stabilizer of `span{e_i | i ∈ S}`. -/
def blockUnipotent (P Q : Matrix ι ι K) : Subgroup (SpecialLinearGroup ι K) where
  carrier := {g | Q * (g : Matrix ι ι K) = Q ∧ (g : Matrix ι ι K) * P = P}
  mul_mem' {g h} hg hh := by
    refine ⟨?_, ?_⟩
    · rw [coe_mul, ← Matrix.mul_assoc, hg.1, hh.1]
    · rw [coe_mul, Matrix.mul_assoc, hh.2, hg.2]
  one_mem' := by simp
  inv_mem' {g} hg := by
    refine ⟨?_, ?_⟩
    · calc Q * ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K)
          = (Q * (g : Matrix ι ι K)) * ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) := by
            rw [hg.1]
        _ = Q := by rw [Matrix.mul_assoc, ← coe_mul, mul_inv_cancel, coe_one, Matrix.mul_one]
    · calc ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * P
          = ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * ((g : Matrix ι ι K) * P) := by
            rw [hg.2]
        _ = P := by rw [← Matrix.mul_assoc, ← coe_mul, inv_mul_cancel, coe_one, Matrix.one_mul]

theorem mem_blockUnipotent {P Q : Matrix ι ι K} {g : SpecialLinearGroup ι K} :
    g ∈ blockUnipotent P Q ↔ Q * (g : Matrix ι ι K) = Q ∧ (g : Matrix ι ι K) * P = P :=
  Iff.rfl

/-- `{g ∈ SL | P g = g P ∧ Q g = g Q}`: block diagonal matrices for `P = diag(1_S)`. -/
def blockLevi (P Q : Matrix ι ι K) : Subgroup (SpecialLinearGroup ι K) where
  carrier := {g | P * (g : Matrix ι ι K) = (g : Matrix ι ι K) * P ∧
    Q * (g : Matrix ι ι K) = (g : Matrix ι ι K) * Q}
  mul_mem' {g h} hg hh := by
    refine ⟨?_, ?_⟩
    · rw [coe_mul, ← Matrix.mul_assoc, hg.1, Matrix.mul_assoc, hh.1, Matrix.mul_assoc]
    · rw [coe_mul, ← Matrix.mul_assoc, hg.2, Matrix.mul_assoc, hh.2, Matrix.mul_assoc]
  one_mem' := by simp
  inv_mem' {g} hg := by
    have key : ∀ R : Matrix ι ι K, R * (g : Matrix ι ι K) = (g : Matrix ι ι K) * R →
        R * ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) =
          ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * R := by
      intro R hR
      have h1 : ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * (g : Matrix ι ι K) = 1 := by
        rw [← coe_mul, inv_mul_cancel, coe_one]
      have h2 : (g : Matrix ι ι K) * ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) = 1 := by
        rw [← coe_mul, mul_inv_cancel, coe_one]
      calc R * ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K)
          = ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * ((g : Matrix ι ι K) * R) *
              ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) := by
            rw [← Matrix.mul_assoc, h1, Matrix.one_mul]
        _ = ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * (R * (g : Matrix ι ι K)) *
              ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) := by rw [hR]
        _ = ((g⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) * R := by
            rw [Matrix.mul_assoc, Matrix.mul_assoc, h2, Matrix.mul_one]
    exact ⟨key P hg.1, key Q hg.2⟩

theorem mem_blockLevi {P Q : Matrix ι ι K} {g : SpecialLinearGroup ι K} :
    g ∈ blockLevi P Q ↔ P * (g : Matrix ι ι K) = (g : Matrix ι ι K) * P ∧
      Q * (g : Matrix ι ι K) = (g : Matrix ι ι K) * Q :=
  Iff.rfl

theorem blockLevi_comm (P Q : Matrix ι ι K) : blockLevi P Q = blockLevi Q P := by
  ext g
  exact And.comm

/-- **The block unipotent radical is abelian** (only `P + Q = 1` is used: writing `g = 1 + N`,
`h = 1 + M`, one has `N M = N (P + Q) M = (N P) M + N (Q M) = 0`). -/
theorem blockUnipotent_comm {P Q : Matrix ι ι K} (hPQ : P + Q = 1)
    {g h : SpecialLinearGroup ι K} (hg : g ∈ blockUnipotent P Q) (hh : h ∈ blockUnipotent P Q) :
    g * h = h * g := by
  have key : ∀ x y : SpecialLinearGroup ι K, x ∈ blockUnipotent P Q → y ∈ blockUnipotent P Q →
      ((x : Matrix ι ι K) - 1) * ((y : Matrix ι ι K) - 1) = 0 := by
    intro x y hx hy
    calc ((x : Matrix ι ι K) - 1) * ((y : Matrix ι ι K) - 1)
        = ((x : Matrix ι ι K) - 1) * (P + Q) * ((y : Matrix ι ι K) - 1) := by
          rw [hPQ, Matrix.mul_one]
      _ = ((x : Matrix ι ι K) * P - P) * ((y : Matrix ι ι K) - 1) +
            ((x : Matrix ι ι K) - 1) * (Q * (y : Matrix ι ι K) - Q) := by noncomm_ring
      _ = 0 := by rw [hx.2, hy.1, sub_self, sub_self, Matrix.zero_mul, Matrix.mul_zero, add_zero]
  have e : ∀ x y : SpecialLinearGroup ι K, ((x : Matrix ι ι K) * (y : Matrix ι ι K)) =
      ((x : Matrix ι ι K) - 1) * ((y : Matrix ι ι K) - 1) + (x : Matrix ι ι K) +
        (y : Matrix ι ι K) - 1 := by
    intro x y; noncomm_ring
  apply Subtype.ext
  rw [coe_mul, coe_mul, e g h, e h g, key g h hg hh, key h g hh hg, zero_add, zero_add,
    add_comm (g : Matrix ι ι K)]

instance blockUnipotent_isMulCommutative {P Q : Matrix ι ι K} [Fact (P + Q = 1)] :
    IsMulCommutative (blockUnipotent P Q) :=
  ⟨⟨fun a b => Subtype.ext (blockUnipotent_comm (Fact.out) a.2 b.2)⟩⟩

theorem isNilpotent_blockUnipotent {P Q : Matrix ι ι K} (hPQ : P + Q = 1) :
    Group.IsNilpotent (blockUnipotent P Q) := by
  have : Fact (P + Q = 1) := ⟨hPQ⟩
  infer_instance

/-- Conjugation by a block-diagonal element preserves the block unipotent radical. -/
theorem conj_mem_blockUnipotent {P Q : Matrix ι ι K} {l g : SpecialLinearGroup ι K}
    (hl : l ∈ blockLevi P Q) (hg : g ∈ blockUnipotent P Q) :
    l * g * l⁻¹ ∈ blockUnipotent P Q := by
  have hli : l⁻¹ ∈ blockLevi P Q := inv_mem hl
  have h2 : (l : Matrix ι ι K) * ((l⁻¹ : SpecialLinearGroup ι K) : Matrix ι ι K) = 1 := by
    rw [← coe_mul, mul_inv_cancel, coe_one]
  refine ⟨?_, ?_⟩
  · rw [coe_mul, coe_mul, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hl.2, Matrix.mul_assoc _ _ (g : Matrix ι ι K),
      hg.1, Matrix.mul_assoc, hli.2, ← Matrix.mul_assoc, h2, Matrix.one_mul]
  · rw [coe_mul, coe_mul, Matrix.mul_assoc, ← hli.1, ← Matrix.mul_assoc, Matrix.mul_assoc _ _ P, hg.2,
      ← hl.1, Matrix.mul_assoc, h2, Matrix.mul_one]

theorem blockLevi_le_normalizer {P Q : Matrix ι ι K} :
    blockLevi P Q ≤ Subgroup.normalizer (blockUnipotent P Q : Set (SpecialLinearGroup ι K)) := by
  intro l hl
  rw [Subgroup.mem_normalizer_iff]
  intro g
  refine ⟨conj_mem_blockUnipotent hl, fun h => ?_⟩
  have := conj_mem_blockUnipotent (inv_mem hl) h
  simpa [mul_assoc] using this

theorem blockLevi_le_normalizer' {P Q : Matrix ι ι K} :
    blockLevi P Q ≤ Subgroup.normalizer (blockUnipotent Q P : Set (SpecialLinearGroup ι K)) := by
  rw [blockLevi_comm]
  exact blockLevi_le_normalizer

/-! ### Concrete coordinate blocks and transvections -/

/-- The diagonal idempotent `diag(1_S)`. -/
def indicatorDiag (S : Finset ι) : Matrix ι ι K := diagonal fun i => if i ∈ S then 1 else 0

/-- The complementary diagonal idempotent `diag(1_{Sᶜ})`. -/
def coindicatorDiag (S : Finset ι) : Matrix ι ι K := diagonal fun i => if i ∈ S then 0 else 1

omit [Fintype ι] in
theorem indicatorDiag_add (S : Finset ι) :
    (indicatorDiag S : Matrix ι ι K) + coindicatorDiag S = 1 := by
  rw [indicatorDiag, coindicatorDiag, diagonal_add, ← diagonal_one]
  congr 1
  funext i
  split_ifs <;> simp

omit [Fintype ι] in
theorem coindicatorDiag_add (S : Finset ι) :
    (coindicatorDiag S : Matrix ι ι K) + indicatorDiag S = 1 := by
  rw [add_comm, indicatorDiag_add]

private theorem diagonal_mul_single' (d : ι → K) (i j : ι) (c : K) :
    diagonal d * single i j c = single i j (d i * c) := by
  ext a b
  rw [diagonal_mul]
  by_cases ha : i = a <;> by_cases hb : j = b <;> simp [ha, hb]

private theorem single_mul_diagonal' (d : ι → K) (i j : ι) (c : K) :
    single i j c * diagonal d = single i j (c * d j) := by
  ext a b
  rw [mul_diagonal]
  by_cases ha : i = a <;> by_cases hb : j = b <;> simp [ha, hb]

theorem transvection_mem_blockUnipotent {d e : ι → K} {i j : ι} (hij : i ≠ j) (c : K)
    (hi : e i = 0) (hj : d j = 0) :
    transvection hij c ∈ blockUnipotent (diagonal d) (diagonal e) := by
  refine ⟨?_, ?_⟩
  · rw [transvection_coe, Matrix.mul_add, Matrix.mul_one, diagonal_mul_single', hi, zero_mul,
      single_zero, add_zero]
  · rw [transvection_coe, Matrix.add_mul, Matrix.one_mul, single_mul_diagonal', hj, mul_zero,
      single_zero, add_zero]

theorem transvection_mem_blockLevi {d e : ι → K} {i j : ι} (hij : i ≠ j) (c : K)
    (hd : d i = d j) (he : e i = e j) :
    transvection hij c ∈ blockLevi (diagonal d) (diagonal e) := by
  refine ⟨?_, ?_⟩
  · rw [transvection_coe, Matrix.mul_add, Matrix.mul_one, Matrix.add_mul, Matrix.one_mul,
      diagonal_mul_single', single_mul_diagonal', hd, mul_comm (d j) c]
  · rw [transvection_coe, Matrix.mul_add, Matrix.mul_one, Matrix.add_mul, Matrix.one_mul,
      diagonal_mul_single', single_mul_diagonal', he, mul_comm (e j) c]

/-- `E_{ij}(c)` lies in the radical of the stabilizer of `span{e_k | k ∈ S}` for `i ∈ S`,
`j ∉ S`. -/
theorem transvection_mem_blockUnipotent_indicator {S : Finset ι} {i j : ι} (hij : i ≠ j) (c : K)
    (hi : i ∈ S) (hj : j ∉ S) :
    transvection hij c ∈ blockUnipotent (indicatorDiag S) (coindicatorDiag S) :=
  transvection_mem_blockUnipotent hij c (by simp [hi]) (by simp [hj])

/-- `E_{ij}(c)` lies in the opposite radical for `i ∉ S`, `j ∈ S`. -/
theorem transvection_mem_blockUnipotent_coindicator {S : Finset ι} {i j : ι} (hij : i ≠ j)
    (c : K) (hi : i ∉ S) (hj : j ∈ S) :
    transvection hij c ∈ blockUnipotent (coindicatorDiag S) (indicatorDiag S) :=
  transvection_mem_blockUnipotent hij c (by simp [hi]) (by simp [hj])

/-- `E_{ij}(c)` is block diagonal when `i, j` are on the same side of `S`. -/
theorem transvection_mem_blockLevi_indicator {S : Finset ι} {i j : ι} (hij : i ≠ j) (c : K)
    (h : i ∈ S ↔ j ∈ S) :
    transvection hij c ∈ blockLevi (indicatorDiag S) (coindicatorDiag S) := by
  exact transvection_mem_blockLevi hij c (by simp only [h]) (by simp only [h])

/-! ### Generation by transvections -/

/-- A subgroup of `SL_n(K)`, `K` a field, containing every transvection is everything. -/
theorem eq_top_of_forall_transvection_mem {K : Type*} [Field K] (H : Subgroup (SpecialLinearGroup ι K))
    (h : ∀ (i j : ι) (hij : i ≠ j) (c : K), transvection hij c ∈ H) : H = ⊤ := by
  rw [eq_top_iff, ← closure_range_toSpecialLinearGroup_eq_top_of_field, Subgroup.closure_le]
  rintro _ ⟨t, rfl⟩
  exact h t.i t.j t.hij t.c

/-- The subgroup generated by the transvections `E_{ij}(c)` with `R i j`. -/
def transvectionClosure (R : ι → ι → Prop) : Subgroup (SpecialLinearGroup ι K) :=
  Subgroup.closure {g | ∃ (i j : ι) (hij : i ≠ j) (c : K), R i j ∧ transvection hij c = g}

theorem transvection_mem_transvectionClosure {R : ι → ι → Prop} {i j : ι} (hij : i ≠ j) (c : K)
    (h : R i j) : transvection hij c ∈ (transvectionClosure R : Subgroup (SpecialLinearGroup ι K)) :=
  Subgroup.subset_closure ⟨i, j, hij, c, h, rfl⟩

theorem transvectionClosure_le {R : ι → ι → Prop} {H : Subgroup (SpecialLinearGroup ι K)}
    (h : ∀ (i j : ι) (hij : i ≠ j) (c : K), R i j → transvection hij c ∈ H) :
    transvectionClosure R ≤ H := by
  rw [transvectionClosure, Subgroup.closure_le]
  rintro _ ⟨i, j, hij, c, hR, rfl⟩
  exact h i j hij c hR

/-- `⁅E_{ik}(c), E_{kj}(1)⁆ = E_{ij}(c)` puts `E_{ij}(c)` in any subgroup containing
`E_{ik}(c)` and `E_{kj}(1)`. -/
theorem transvection_mem_of_commutator {H : Subgroup (SpecialLinearGroup ι K)} {i j k : ι}
    (hij : i ≠ j) (hik : i ≠ k) (hkj : k ≠ j) (c : K) (h1 : transvection hik c ∈ H)
    (h2 : transvection hkj (1 : K) ∈ H) : transvection hij c ∈ H := by
  have := commutatorElement_transvection hik hkj hij c (1 : K)
  rw [mul_one] at this
  rw [← this, commutatorElement_def]
  exact H.mul_mem (H.mul_mem (H.mul_mem h1 h2) (H.inv_mem h1)) (H.inv_mem h2)

/-- **The two opposite radicals of a maximal block parabolic generate `SL_n(K)`**, if both
blocks are nonempty. -/
theorem blockUnipotent_sup_eq_top {K : Type*} [Field K] {S : Finset ι} {a b : ι} (ha : a ∈ S)
    (hb : b ∉ S) :
    blockUnipotent (indicatorDiag S) (coindicatorDiag S) ⊔
      blockUnipotent (coindicatorDiag S) (indicatorDiag S) =
        (⊤ : Subgroup (SpecialLinearGroup ι K)) := by
  apply eq_top_of_forall_transvection_mem
  intro i j hij c
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S
  · have hib : i ≠ b := fun h => hb (h ▸ hi)
    have hbj : b ≠ j := fun h => hb (h ▸ hj)
    exact transvection_mem_of_commutator hij hib hbj c
      (Subgroup.mem_sup_left (transvection_mem_blockUnipotent_indicator hib c hi hb))
      (Subgroup.mem_sup_right (transvection_mem_blockUnipotent_coindicator hbj 1 hb hj))
  · exact Subgroup.mem_sup_left (transvection_mem_blockUnipotent_indicator hij c hi hj)
  · exact Subgroup.mem_sup_right (transvection_mem_blockUnipotent_coindicator hij c hi hj)
  · have hia : i ≠ a := fun h => hi (h ▸ ha)
    have haj : a ≠ j := fun h => hj (h ▸ ha)
    exact transvection_mem_of_commutator hij hia haj c
      (Subgroup.mem_sup_right (transvection_mem_blockUnipotent_coindicator hia c hi ha))
      (Subgroup.mem_sup_left (transvection_mem_blockUnipotent_indicator haj 1 ha hj))

end Matrix.SpecialLinearGroup
