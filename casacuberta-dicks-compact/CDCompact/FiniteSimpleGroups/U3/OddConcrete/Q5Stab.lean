/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5Aut
import CFSG.ThirdParty.QiuzhenCFSG.Theory.AutAlternating

/-!
# `U₃(5)`: `stab` (Schur route)

`stab`: `σ ∈ 𝒢`, `σ(M) = M` ⇒ `σ = conj m`, `m ∈ M`. See `Q5Aut.lean` for the outline.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open CFSG.Alternating.Multipliers CFSG.LocalAnalysis.ComponentInitial

namespace CDCompact.U3OddConcrete.Q5

theorem ψ_M_equiv (y : M) : ψ (M_equiv y) = y :=
  congrArg Subtype.val ((MonoidHom.ofInjective ψ_injective).apply_symm_apply y)


theorem center_cube {z : SU5} (hz : z ∈ Subgroup.center SU5) : z ^ 3 = 1 := by
  obtain ⟨b, hb⟩ := val_center hz
  have hdet := ((mem_SUid_iff σ25).mp z.2).1
  rw [hb] at hdet
  have hb3 : b ^ 3 = 1 := by
    simpa [Matrix.det_fin_three, Matrix.scalar_apply, pow_three, mul_assoc] using hdet
  apply val_injective
  change ((z ^ 3 : SU5) : GL (Fin 3) K).val = 1
  rw [pow_three', val_mul, val_mul, hb, ← map_mul, ← map_mul,
    show b * b * b = b ^ 3 by ring, hb3, map_one]

/-- In an abelian group of exponent `3`, `x² = 1 → x = 1`. -/
theorem eq_one_of_sq {G : Type*} [Group G] {x : G} (h3 : x ^ 3 = 1) (h2 : x ^ 2 = 1) : x = 1 := by
  have : x = x ^ 3 * (x ^ 2)⁻¹ := by group
  rw [this, h3, h2]; group

theorem conjSU_zSU (B : GU5) (k : Fin 3) : conjSU B (zSU k) = zSU k := by
  have hz := zSU_mem_center k
  apply Subtype.ext
  rw [conjSU_val]
  have : (B : GL (Fin 3) K) * ((zSU k : SU5) : GL (Fin 3) K) =
      ((zSU k : SU5) : GL (Fin 3) K) * B := by
    apply Units.ext
    simp only [Units.val_mul, zSU, toSU_val, zMat]
    exact (Matrix.scalar_commute _ (fun _ => Commute.all _ _) _).symm
  rw [this, mul_inv_cancel_right]

/-- Elements of `GU₃(5)` fixing every `[carm i]` act trivially. -/
theorem Γ_eq_one {B : GU5} (hB : ∀ i, Γ B (mk (g i)) = mk (g i)) : Γ B = 1 := by
  -- `B g_i B⁻¹ = g_i z_i` with `z_i` central
  have hz : ∀ i, ∃ z ∈ Subgroup.center SU5, conjSU B (g i) = g i * z := by
    intro i
    have h := hB i
    rw [Γ_mk, QuotientGroup.mk'_apply, QuotientGroup.mk'_apply, eq_comm, QuotientGroup.eq] at h
    exact ⟨_, h, by group⟩
  choose z hzc hzB using hz
  have hcomm : ∀ i (x : SU5), x * z i = z i * x := fun i x =>
    (Subgroup.mem_center_iff.mp (hzc i) x)
  -- the relations force `z_i z_j = 1`
  have hpair : ∀ i j, i ≠ j → z i * z j = 1 := by
    intro i j hij
    have h := congrArg (conjSU B) (g_sq i j hij)
    rw [conjSU_zSU, map_pow, map_mul, hzB, hzB] at h
    have e : (g i * z i * (g j * z j)) ^ 2 = (g i * g j) ^ 2 * (z i * z j) ^ 2 := by
      have c1 : ∀ x : SU5, x * (z i * z j) = (z i * z j) * x := fun x => by
        rw [← mul_assoc, hcomm i x, mul_assoc, hcomm j x, ← mul_assoc]
      have e1 : g i * z i * (g j * z j) = g i * g j * (z i * z j) := by
        rw [mul_assoc (g i), ← mul_assoc (z i) (g j), ← hcomm i (g j)]; group
      rw [e1]
      exact (Commute.mul_pow (c1 (g i * g j)) 2)
    rw [e, g_sq i j hij] at h
    have h2 : (z i * z j) ^ 2 = 1 := by
      have := congrArg (fun x => (zSU (relsq i j))⁻¹ * x) h
      simpa using this
    have h3 : (z i * z j) ^ 3 = 1 :=
      center_cube (Subgroup.mul_mem _ (hzc i) (hzc j))
    exact eq_one_of_sq h3 h2
  have hz1 : z 1 = 1 := by
    have a := hpair 0 1 (by decide)
    have b := hpair 0 2 (by decide)
    have c := hpair 1 2 (by decide)
    have e12 : z 1 = z 2 := by rw [← a] at b; exact (mul_left_cancel b).symm
    rw [← e12] at c
    exact eq_one_of_sq (center_cube (hzc 1)) (by rw [sq]; exact c)
  have hz0 : z 0 = 1 := by
    have := hpair 0 1 (by decide); rw [hz1, mul_one] at this; exact this
  have hzall : ∀ i, z i = 1 := by
    intro i
    by_cases hi : i = 0
    · rw [hi]; exact hz0
    · have := hpair 0 i (Ne.symm hi); rw [hz0, one_mul] at this; exact this
  -- `B` commutes with all `carm i`, hence is scalar
  have hcm : ∀ i, Commute ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) (carm i) := by
    intro i
    have h := congrArg (fun x : SU5 => ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) (hzB i)
    simp only [conjSU_val, hzall, mul_one, Units.val_mul] at h
    change ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * carm i *
      ((B : GL (Fin 3) K)⁻¹ : GL (Fin 3) K).val = carm i at h
    have hBi : ((B : GL (Fin 3) K)⁻¹ : GL (Fin 3) K).val *
        ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = 1 := by
      rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
    change ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * carm i =
      carm i * ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)
    calc ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * carm i
        = ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * carm i *
            (((B : GL (Fin 3) K)⁻¹ : GL (Fin 3) K).val * ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) := by
          rw [hBi, Matrix.mul_one]
      _ = (((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * carm i *
            ((B : GL (Fin 3) K)⁻¹ : GL (Fin 3) K).val) * ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) := by
          simp only [Matrix.mul_assoc]
      _ = carm i * ((B : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) := by rw [h]
  obtain ⟨b, hb⟩ := scalar_of_commute hcm
  have hcen : (B : GL (Fin 3) K) ∈ Subgroup.center (GL (Fin 3) K) := by
    rw [Subgroup.mem_center_iff]
    intro x
    apply Units.ext
    rw [Units.val_mul, Units.val_mul, hb]
    exact (Matrix.scalar_commute b (fun _ => Commute.all _ _) _).symm
  rw [show Γ B = Γ 1 from Γ_eq_of_central hcen (by simp), map_one]

/-- `det A · σ(det A) = 1` for `A ∈ GU₃(5)`. -/
theorem det_norm {A : GL (Fin 3) K} (hA : A ∈ GU5) :
    σ25 (A : Matrix (Fin 3) (Fin 3) K).det * (A : Matrix (Fin 3) (Fin 3) K).det = 1 := by
  have h := congrArg Matrix.det (show conjTr σ25 (A : Matrix (Fin 3) (Fin 3) K) *
    (A : Matrix (Fin 3) (Fin 3) K) = 1 from hA)
  rw [det_mul, det_one, conjTr, det_transpose] at h
  have e : ((A : Matrix (Fin 3) (Fin 3) K).map σ25).det = σ25 (A : Matrix (Fin 3) (Fin 3) K).det :=
    (RingEquiv.map_det σ25 _).symm
  rwa [e] at h

/-- `(Γ A)³` is inner. -/
theorem Γ_cube_inner (A : GU5) : ∃ x : SU5, Γ A ^ 3 = MulAut.conj (mk x) := by
  set d := ((A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K).det
  have hnorm : σ25 d * d = 1 := det_norm A.2
  have hd : d ≠ 0 := by
    intro h0; rw [show d = 0 from h0, mul_zero] at hnorm; exact zero_ne_one hnorm
  set c : K := d⁻¹
  have hc : σ25 c * c = 1 := by
    simp only [c, map_inv₀]; rw [← mul_inv, hnorm, inv_one]
  set s : GL (Fin 3) K := Matrix.GeneralLinearGroup.scalar (Fin 3) (Units.mk0 c (inv_ne_zero hd))
  have hs_val : (s : Matrix (Fin 3) (Fin 3) K) = Matrix.scalar (Fin 3) c := by
    simp [s, Matrix.GeneralLinearGroup.coe_scalar]
  have hsc_comm : ∀ (a : K) (N : Matrix (Fin 3) (Fin 3) K),
      Matrix.scalar (Fin 3) a * N = N * Matrix.scalar (Fin 3) a := fun a N =>
    (Matrix.scalar_commute a (fun _ => Commute.all _ _) N).eq
  have hs : s ∈ Subgroup.center (GL (Fin 3) K) := by
    rw [Subgroup.mem_center_iff]; intro x; apply Units.ext
    rw [Units.val_mul, Units.val_mul, hs_val]
    exact (hsc_comm c _).symm
  set N : Matrix (Fin 3) (Fin 3) K := (((A : GL (Fin 3) K) ^ 3 : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)
  have hN : N = ((A : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) ^ 3 := Units.val_pow_eq_pow_val _ _
  have h3 : conjTr σ25 N * N = 1 := GU5.pow_mem A.2 3
  have hmem : s * (A : GL (Fin 3) K) ^ 3 ∈ SUid σ25 3 := by
    rw [mem_SUid]
    refine ⟨?_, ?_⟩
    · change ((s : Matrix (Fin 3) (Fin 3) K) * N).det = 1
      rw [hs_val, Matrix.scalar_apply, ← Matrix.smul_eq_diagonal_mul, det_smul, Fintype.card_fin,
        hN, det_pow]
      simp only [c]
      field_simp
      rfl
    · change conjTr σ25 ((s : Matrix (Fin 3) (Fin 3) K) * N) * ((s : Matrix (Fin 3) (Fin 3) K) * N) = 1
      have hsc : conjTr σ25 (Matrix.scalar (Fin 3) c) = Matrix.scalar (Fin 3) (σ25 c) := by
        refine Matrix.ext fun i j => ?_
        by_cases h : i = j
        · subst h; simp [conjTr, Matrix.scalar_apply]
        · simp [conjTr, Matrix.scalar_apply, Matrix.diagonal_apply, h, Ne.symm h]
      rw [hs_val, conjTr_mul, hsc, ← hsc_comm (σ25 c), Matrix.mul_assoc, ← Matrix.mul_assoc _ _ N,
        ← hsc_comm c, Matrix.mul_assoc, h3, Matrix.mul_one, ← map_mul, hc, map_one]
  refine ⟨⟨_, hmem⟩, ?_⟩
  rw [← map_pow, ← Γ_SU]
  apply Γ_eq_of_central (s := s⁻¹) (Subgroup.inv_mem _ hs)
  change (A : GL (Fin 3) K) ^ 3 = s⁻¹ * (s * (A : GL (Fin 3) K) ^ 3)
  group

theorem mem_normalizer_of_map {n : Q} (h : M.map (MulAut.conj n).toMonoidHom = M) :
    n ∈ Subgroup.normalizer (M : Set Q) := by
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · intro hx
    rw [← h]; exact ⟨x, hx, rfl⟩
  · intro hx
    rw [← h] at hx
    obtain ⟨y, hy, e⟩ := hx
    change n * y * n⁻¹ = n * x * n⁻¹ at e
    rw [mul_left_inj, mul_right_inj] at e
    rwa [← e]

theorem map_pow_eq {σ : MulAut Q} (h : M.map σ.toMonoidHom = M) (k : ℕ) :
    M.map (σ ^ k).toMonoidHom = M := by
  induction k with
  | zero => rw [pow_zero]; exact Subgroup.map_id M
  | succ k ih =>
    rw [pow_succ', show (σ * σ ^ k).toMonoidHom = σ.toMonoidHom.comp (σ ^ k).toMonoidHom from rfl,
      ← Subgroup.map_map, ih, h]

/-- **`stab`.** -/
theorem stab (σ : MulAut Q) (hσ : σ ∈ calG) (hM : M.map σ.toMonoidHom = M) :
    ∃ m ∈ M, σ = MulAut.conj m := by
  obtain ⟨A, rfl⟩ := hσ
  have hmem : ∀ x, Γ A (ψ x) ∈ M := fun x => by rw [← hM]; exact ⟨ψ x, ⟨x, rfl⟩, rfl⟩
  -- the automorphism `τ` of `A₇`
  let f : alternatingGroup (Fin 7) →* alternatingGroup (Fin 7) :=
    { toFun := fun x => M_equiv ⟨Γ A (ψ x), hmem x⟩
      map_one' := by
        rw [← map_one M_equiv]; congr 1; exact Subtype.ext (by simp)
      map_mul' := fun x y => by
        rw [← map_mul M_equiv]; congr 1; exact Subtype.ext (by simp) }
  have hfψ : ∀ x, ψ (f x) = Γ A (ψ x) := fun x => ψ_M_equiv _
  have hf : Function.Injective f := fun x y h => ψ_injective (by
    have := congrArg ψ h; rw [hfψ, hfψ] at this; exact (Γ A).injective this)
  let τ : MulAut (alternatingGroup (Fin 7)) :=
    MulEquiv.ofBijective f ⟨hf, Finite.injective_iff_surjective.mp hf⟩
  have hτψ : ∀ x, ψ (τ x) = Γ A (ψ x) := hfψ
  obtain ⟨π, hπ⟩ := CFSG.AlternatingAutomorphism.exists_perm_conj_of_degree_eq_five_or_seven_le
    (n := 7) (Or.inr le_rfl) τ
  -- `π` is even
  obtain ⟨x, hx⟩ := Γ_cube_inner A
  have hxN : mk x ∈ M := by
    rw [← normalizer_M]
    apply mem_normalizer_of_map
    rw [← hx]; exact map_pow_eq hM 3
  obtain ⟨ρ, hρ⟩ := hxN
  have hτ3 : ∀ y, ψ ((τ ^ 3) y) = ψ (ρ * y * ρ⁻¹) := by
    intro y
    rw [map_mul, map_mul, map_inv, hρ, ← MulAut.conj_apply, ← hx]
    simp only [pow_succ, pow_zero, one_mul, MulAut.mul_apply, hτψ]
  have hperm : ∀ y : alternatingGroup (Fin 7),
      π ^ 3 * (y : Equiv.Perm (Fin 7)) * (π ^ 3)⁻¹ = ρ * y * ρ⁻¹ := by
    intro y
    have h1 := congrArg Subtype.val (ψ_injective (hτ3 y))
    calc π ^ 3 * (y : Equiv.Perm (Fin 7)) * (π ^ 3)⁻¹
        = (((τ ^ 3) y : alternatingGroup (Fin 7)) : Equiv.Perm (Fin 7)) := by
          simp only [pow_succ, pow_zero, one_mul, MulAut.mul_apply, hπ]; group
      _ = ρ * y * ρ⁻¹ := h1
  have hρπ : (ρ : Equiv.Perm (Fin 7)) = π ^ 3 := by
    have hc : (ρ : Equiv.Perm (Fin 7))⁻¹ * π ^ 3 ∈ Subgroup.centralizer
        ((alternatingGroup (Fin 7) : Subgroup (Equiv.Perm (Fin 7))) : Set (Equiv.Perm (Fin 7))) := by
      rw [Subgroup.mem_centralizer_iff]
      intro h hh
      have e := hperm ⟨h, hh⟩
      change π ^ 3 * h * (π ^ 3)⁻¹ = (ρ : Equiv.Perm (Fin 7)) * h * (ρ : Equiv.Perm (Fin 7))⁻¹ at e
      calc h * ((ρ : Equiv.Perm (Fin 7))⁻¹ * π ^ 3)
          = (ρ : Equiv.Perm (Fin 7))⁻¹ * ((ρ : Equiv.Perm (Fin 7)) * h *
              (ρ : Equiv.Perm (Fin 7))⁻¹) * π ^ 3 := by group
        _ = (ρ : Equiv.Perm (Fin 7))⁻¹ * π ^ 3 * h := by rw [← e]; group
    rw [CFSG.GroupTheory.AutAlternating.centralizer_alternatingGroup_eq_bot 7 (by norm_num),
      Subgroup.mem_bot, inv_mul_eq_one] at hc
    exact hc
  have hsign : Equiv.Perm.sign π = 1 := by
    have h := Equiv.Perm.mem_alternatingGroup.mp ρ.2
    rw [hρπ, map_pow] at h
    rcases Int.units_eq_one_or (Equiv.Perm.sign π) with h1 | h1
    · exact h1
    · rw [h1] at h; exact absurd h (by decide)
  set π' : alternatingGroup (Fin 7) := ⟨π, Equiv.Perm.mem_alternatingGroup.mpr hsign⟩
  have hτπ : ∀ y, τ y = π' * y * π'⁻¹ := fun y => Subtype.ext (hπ y)
  -- `B = m̃⁻¹ A` acts trivially
  obtain ⟨mt, hmt⟩ := mk_surjective (ψ π')
  refine ⟨ψ π', ⟨π', rfl⟩, ?_⟩
  set B : GU5 := ⟨(mt : GL (Fin 3) K), SU_le_GU mt.2⟩⁻¹ * A
  have hΓB : Γ B = (MulAut.conj (ψ π'))⁻¹ * Γ A := by
    rw [map_mul, map_inv, Γ_SU, hmt]
  have hB1 : Γ B = 1 := by
    apply Γ_eq_one
    intro i
    rw [hΓB, MulAut.mul_apply, ← ψ_ca, ← hτψ, hτπ]
    have e : ψ (π' * ca i * π'⁻¹) = MulAut.conj (ψ π') (ψ (ca i)) := by
      rw [MulAut.conj_apply, map_mul, map_mul, map_inv]
    rw [e, MulAut.inv_apply_self]
  rw [hΓB, inv_mul_eq_one] at hB1
  exact hB1.symm

end CDCompact.U3OddConcrete.Q5
