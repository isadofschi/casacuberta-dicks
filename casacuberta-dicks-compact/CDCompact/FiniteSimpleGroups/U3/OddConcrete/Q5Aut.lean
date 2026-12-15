/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5Quot
import CFSG.Permutation.AlternatingAutomorphism.Conjugation

/-!
# `U₃(5)`: the diagonal automorphisms and the stabilizer of `A₇` (Schur route)

`GU5 = GU₃(5)` acts on `Q = SU₃(5)/Z` by conjugation (`Γ`); `𝒢 = range Γ ⊇ Inn Q`.
**`stab`**: if `Γ A` maps `M ≅ A₇` to itself then `Γ A = conj m` with `m ∈ M`:
1. `Γ A` restricted to `M` is conjugation by some `π ∈ S₇` (`Aut A₇ = S₇`, AxiomMath
   `exists_perm_conj_of_degree_eq_five_or_seven_le`);
2. `π` is even: `(Γ A)³ = Γ(det(A)⁻¹ A³)` is inner, normalizes `M`, and `N_Q(M) = M`;
3. `B = m̃⁻¹ A` fixes `M` pointwise, so `B carm_i = cᵢ carm_i B` with `cᵢ³ = 1`; the relations
   `(carm_i carm_j)² ∈ Z` force `cᵢ = 1`, and the `carm_i` span `M₃(𝔽₂₅)` (`spanW`, `spanC`),
   so `B` is scalar (Schur) and `Γ B = 1`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open CFSG.Alternating.Multipliers CFSG.LocalAnalysis.ComponentInitial

namespace CDCompact.U3OddConcrete.Q5

/-! ### Commuting with the generators forces a scalar -/

/-- Index of the matrix unit `(a, b)` in `spanC`. -/
def uidx (a b : Fin 3) : Fin 9 := ⟨3 * a + b, by omega⟩

theorem span_ok : ∀ a b : Fin 3,
    (∑ s : Fin 9, spanC (uidx a b) s • wordMat (spanW s)) = Matrix.single a b 1 := by
  decide +kernel

theorem commute_wordMat {B : Matrix (Fin 3) (Fin 3) K} (h : ∀ i, Commute B (carm i))
    (w : List (Fin 5)) : Commute B (wordMat w) := by
  induction w with
  | nil => exact Commute.one_right B
  | cons a w ih =>
    simp only [wordMat, List.map_cons, List.prod_cons] at ih ⊢
    exact (h a).mul_right ih

theorem scalar_of_commute {B : Matrix (Fin 3) (Fin 3) K} (h : ∀ i, Commute B (carm i)) :
    ∃ b : K, B = Matrix.scalar (Fin 3) b := by
  obtain ⟨b, hb⟩ := mem_range_scalar_of_commute_single (M := B) fun a c _ => by
    show Commute (Matrix.single a c 1) B
    rw [← span_ok a c]
    exact (Commute.sum_right _ _ _ fun s _ =>
      (commute_wordMat h (spanW s)).smul_right _).symm
  exact ⟨b, hb.symm⟩

theorem val_center {z : SU5} (hz : z ∈ Subgroup.center SU5) :
    ∃ b : K, ((z : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = Matrix.scalar (Fin 3) b := by
  rw [Subgroup.mem_center_iff] at hz
  refine scalar_of_commute fun i => ?_
  have := congrArg (fun x : SU5 => ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) (hz (g i))
  simp only [val_mul] at this
  exact this.symm

/-! ### `GU₃(5)` and `Γ` -/

/-- `GU₃(5)` for the identity form. -/
def GU5 : Subgroup (GL (Fin 3) K) where
  carrier := {A | conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K) * (A : Matrix (Fin 3) (Fin 3) K) = 1}
  mul_mem' {A B} hA hB := by
    simp only [Set.mem_ofPred_eq, Units.val_mul, conjTr_mul] at hA hB ⊢
    simp only [Matrix.mul_assoc]
    rw [← Matrix.mul_assoc (conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K)), hA, Matrix.one_mul, hB]
  one_mem' := by simp [conjTr_one]
  inv_mem' {A} hA := by
    simp only [Set.mem_ofPred_eq] at hA ⊢
    have hAB : (A : Matrix (Fin 3) (Fin 3) K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) = 1 := by
      rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    have key : conjTr σ25 ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) *
        (conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K) * (A : Matrix (Fin 3) (Fin 3) K)) *
          ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) =
        conjTr σ25 ((A : Matrix _ _ K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K)) *
          ((A : Matrix _ _ K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K)) := by
      rw [conjTr_mul]; simp only [Matrix.mul_assoc]
    rw [hA, Matrix.mul_one, hAB, conjTr_one, Matrix.one_mul] at key
    exact key

theorem mem_GU5 {A : GL (Fin 3) K} :
    A ∈ GU5 ↔ conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K) * (A : Matrix (Fin 3) (Fin 3) K) = 1 :=
  Iff.rfl

theorem SU_le_GU : SUid σ25 3 ≤ GU5 := fun x hx => (mem_SUid.mp hx).2

theorem conj_mem {A : GL (Fin 3) K} (hA : A ∈ GU5) {x : GL (Fin 3) K} (hx : x ∈ SUid σ25 3) :
    A * x * A⁻¹ ∈ SUid σ25 3 := by
  rw [mem_SUid] at hx ⊢
  have hAi : A⁻¹ ∈ GU5 := GU5.inv_mem hA
  have hAA : (A : Matrix (Fin 3) (Fin 3) K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) = 1 := by
    rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
  refine ⟨?_, ?_⟩
  · simp only [Units.val_mul, det_mul, hx.1, mul_one]
    rw [mul_comm, ← det_mul, ← Units.val_mul, inv_mul_cancel, Units.val_one, det_one]
  · simp only [Units.val_mul, conjTr_mul]
    have h1 := mem_GU5.mp hA
    have h2 := mem_GU5.mp hAi
    calc conjTr σ25 ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) *
          (conjTr σ25 (x : Matrix (Fin 3) (Fin 3) K) * conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K)) *
          ((A : Matrix (Fin 3) (Fin 3) K) * (x : Matrix (Fin 3) (Fin 3) K) *
            ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K))
        = conjTr σ25 ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) *
          (conjTr σ25 (x : Matrix (Fin 3) (Fin 3) K) *
            (conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K) * (A : Matrix (Fin 3) (Fin 3) K)) *
              (x : Matrix (Fin 3) (Fin 3) K)) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) := by
          simp only [Matrix.mul_assoc]
      _ = 1 := by rw [h1, Matrix.mul_one, hx.2, Matrix.mul_one, h2]

/-- Conjugation by `A ∈ GU₃(5)` on `SU₃(5)`. -/
noncomputable def conjSU (A : GU5) : SU5 ≃* SU5 where
  toFun x := ⟨A * x * (A : GL (Fin 3) K)⁻¹, conj_mem A.2 x.2⟩
  invFun x := ⟨(A : GL (Fin 3) K)⁻¹ * x * (A : GL (Fin 3) K), by
    simpa using conj_mem (GU5.inv_mem A.2) x.2⟩
  left_inv x := Subtype.ext (by simp [mul_assoc])
  right_inv x := Subtype.ext (by simp [mul_assoc])
  map_mul' x y := Subtype.ext (by simp [mul_assoc])

@[simp] theorem conjSU_val (A : GU5) (x : SU5) :
    ((conjSU A x : SU5) : GL (Fin 3) K) = A * x * (A : GL (Fin 3) K)⁻¹ := rfl

theorem conjSU_map_center (A : GU5) :
    (Subgroup.center SU5).map (conjSU A : SU5 →* SU5) = Subgroup.center SU5 :=
  L27.map_center_eq _

theorem conjSU_one (x : SU5) : conjSU 1 x = x := Subtype.ext (by simp)

theorem conjSU_mul (A B : GU5) (x : SU5) : conjSU (A * B) x = conjSU A (conjSU B x) :=
  Subtype.ext (by simp [mul_assoc])

/-- The action of `GU₃(5)` on `U₃(5)`. -/
noncomputable def Γ : GU5 →* MulAut Q where
  toFun A := QuotientGroup.congr _ _ (conjSU A) (conjSU_map_center A)
  map_one' := by
    ext q
    induction q using QuotientGroup.induction_on with
    | H x => rw [QuotientGroup.congr_mk, conjSU_one]; rfl
  map_mul' A B := by
    ext q
    induction q using QuotientGroup.induction_on with
    | H x =>
      rw [MulAut.mul_apply, QuotientGroup.congr_mk, QuotientGroup.congr_mk, QuotientGroup.congr_mk,
        conjSU_mul]

theorem Γ_mk (A : GU5) (x : SU5) : Γ A (mk x) = mk (conjSU A x) :=
  QuotientGroup.congr_mk _ _ _ (conjSU_map_center A) x

theorem Γ_SU (x : SU5) : Γ ⟨x, SU_le_GU x.2⟩ = MulAut.conj (mk x) := by
  ext q
  induction q using QuotientGroup.induction_on with
  | H y =>
    show mk (conjSU _ y) = mk x * mk y * (mk x)⁻¹
    rw [← map_inv, ← map_mul, ← map_mul]
    congr 1

theorem Γ_eq_of_central {A B : GU5} {s : GL (Fin 3) K} (hs : s ∈ Subgroup.center (GL (Fin 3) K))
    (h : (A : GL (Fin 3) K) = s * B) : Γ A = Γ B := by
  ext q
  induction q using QuotientGroup.induction_on with
  | H y =>
    change Γ A (mk y) = Γ B (mk y)
    rw [Γ_mk, Γ_mk]
    congr 1
    apply Subtype.ext
    simp only [conjSU_val]
    rw [h]
    have e : s * ((B : GL (Fin 3) K) * y * (B : GL (Fin 3) K)⁻¹) =
        ((B : GL (Fin 3) K) * y * (B : GL (Fin 3) K)⁻¹) * s :=
      (Subgroup.mem_center_iff.mp hs _).symm
    calc s * (B : GL (Fin 3) K) * y * (s * B)⁻¹
        = s * ((B : GL (Fin 3) K) * y * (B : GL (Fin 3) K)⁻¹) * s⁻¹ := by group
      _ = (B : GL (Fin 3) K) * y * (B : GL (Fin 3) K)⁻¹ := by rw [e]; group

/-- `𝒢 = PGU₃(5)` acting on `U₃(5)`. -/
noncomputable def calG : Subgroup (MulAut Q) := Γ.range

theorem inn_le : (MulAut.conj : Q →* MulAut Q).range ≤ calG := by
  rintro _ ⟨q, rfl⟩
  obtain ⟨x, rfl⟩ := mk_surjective q
  exact ⟨⟨x, SU_le_GU x.2⟩, Γ_SU x⟩

end CDCompact.U3OddConcrete.Q5
