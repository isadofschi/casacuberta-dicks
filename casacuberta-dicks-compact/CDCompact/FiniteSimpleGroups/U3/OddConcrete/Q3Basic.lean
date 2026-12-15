/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q3Data
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.TolMain
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.L27
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Reach

/-!
# `SU₃(3)`: the explicit frame, points and permutation representation

Over `F9` with `σ9 = (·)³`: the frame `F3 = (vA, vE, vB)`, the elements `g k ∈ SUid σ9 3`
(from `Q3Data.gens`), the bijection `eΩ : Fin 28 ≃ isoPts σ9 3` (`reps`), and the faithful
permutation representation `rhoM : SUid σ9 3 →* Perm (Fin 28)` with `rhoM (g k) = perm k`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open scoped MatrixGroups

namespace CDCompact.U3OddConcrete.Q3

/-- The hermitian form, computably. -/
def hc (x y : Fin 3 → K) : K := cj9 (x 0) * y 0 + cj9 (x 1) * y 1 + cj9 (x 2) * y 2

theorem herm_eq (x y : Fin 3 → K) : herm σ9 x y = hc x y := by
  simp only [herm_def, Fin.sum_univ_three, σ9_apply, hc]

theorem map_σ9 (A : Matrix (Fin 3) (Fin 3) K) : A.map σ9 = A.map cj9 :=
  Matrix.ext fun i j => by rw [Matrix.map_apply, Matrix.map_apply, σ9_apply]

/-- An explicit matrix of `SU₃(3)`. -/
noncomputable def toSU (A : Matrix (Fin 3) (Fin 3) K) (hdet : A.det = 1)
    (hu : (A.map cj9)ᵀ * A = 1) : SUid σ9 3 :=
  ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero A (by rw [hdet]; exact one_ne_zero),
    mem_SUid.mpr ⟨hdet, by rw [conjTr, map_σ9]; exact hu⟩⟩

@[simp] theorem toSU_val (A : Matrix (Fin 3) (Fin 3) K) (hdet hu) :
    (((toSU A hdet hu : SUid σ9 3) : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = A := rfl

theorem toSU_smul (A : Matrix (Fin 3) (Fin 3) K) (hdet hu) (v : Fin 3 → K) :
    toSU A hdet hu • v = A *ᵥ v := rfl

theorem gens_det : ∀ k, (gens k).det = 1 := by
  intro k; rw [Matrix.det_fin_three]; revert k; decide +kernel

theorem gens_unit : ∀ k, ((gens k).map cj9)ᵀ * gens k = 1 := by decide +kernel

/-- The elements `g k`. -/
noncomputable def g (k : Fin 8) : SUid σ9 3 := toSU (gens k) (gens_det k) (gens_unit k)

theorem g_smul (k : Fin 8) (v : Fin 3 → K) : g k • v = gens k *ᵥ v := rfl

theorem val_injective : Function.Injective
    (fun x : SUid σ9 3 => ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) :=
  fun _ _ h => Subtype.ext (Units.ext h)

theorem val_mul (x y : SUid σ9 3) :
    (((x * y : SUid σ9 3) : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) =
      ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * ((y : GL (Fin 3) K) : Matrix _ _ K) := rfl

/-! ### The frame -/

theorem frame_herm : hc vA vA = 0 ∧ hc vB vB = 0 ∧ hc vA vB = 1 ∧ hc vB vA = 1 ∧
    hc vE vE = 1 ∧ hc vA vE = 0 ∧ hc vE vA = 0 ∧ hc vB vE = 0 ∧ hc vE vB = 0 := by
  decide +kernel

theorem frame_mul : (Matrix.of fun i k => ![vA, vE, vB] k i) *
    (Matrix.of fun k j => cj9 (![vB, vE, vA] k j)) = 1 := by decide +kernel

theorem frame_det : (Matrix.of fun i j => ![vA, vE, vB] j i).det ≠ 0 := by
  rw [Matrix.det_fin_three]; decide +kernel

theorem frame_expand (v : Fin 3 → K) :
    v = herm σ9 vB v • vA + herm σ9 vE v • vE + herm σ9 vA v • vB := by
  funext i
  have h := congrArg (fun M => (M *ᵥ v) i) frame_mul
  simp only [one_mulVec] at h
  rw [← h]
  simp only [herm_eq, hc, mulVec, dotProduct, Fin.sum_univ_three, Matrix.mul_apply, Matrix.of_apply,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

/-- The hyperbolic frame of `SU₃(3)`. -/
noncomputable def F3 : Frame σ9 where
  a := vA
  e := vE
  b := vB
  haa := by rw [herm_eq]; exact frame_herm.1
  hbb := by rw [herm_eq]; exact frame_herm.2.1
  hab := by rw [herm_eq]; exact frame_herm.2.2.1
  hba := by rw [herm_eq]; exact frame_herm.2.2.2.1
  hee := by rw [herm_eq]; exact frame_herm.2.2.2.2.1
  hae := by rw [herm_eq]; exact frame_herm.2.2.2.2.2.1
  hea := by rw [herm_eq]; exact frame_herm.2.2.2.2.2.2.1
  hbe := by rw [herm_eq]; exact frame_herm.2.2.2.2.2.2.2.1
  heb := by rw [herm_eq]; exact frame_herm.2.2.2.2.2.2.2.2
  expand := frame_expand
  hdet := frame_det

/-! ### The isotropic points -/

theorem reps_ok : ∀ i, reps i ≠ 0 ∧ hc (reps i) (reps i) = 0 := by decide +kernel

/-- The `i`-th isotropic point. -/
noncomputable def pt' (i : Fin 28) : isoPts σ9 3 :=
  pt (reps i) (reps_ok i).1 (by rw [herm_eq]; exact (reps_ok i).2)

theorem perm_ok : ∀ k i, ∃ c : K, c • reps (perm k i) = gens k *ᵥ reps i := by decide +kernel

theorem g_smul_pt' (k : Fin 8) (i : Fin 28) : g k • pt' i = pt' (perm k i) := by
  rw [pt', pt', smul_pt, pt_eq_pt_iff]
  exact perm_ok k i

theorem reps_inj : ∀ i j, (∃ c : K, c • reps j = reps i) → i = j := by decide +kernel

theorem pt'_injective : Function.Injective pt' := fun i j h =>
  reps_inj i j ((pt_eq_pt_iff _ _ _ _).mp h)

theorem cover : ∀ x z : K, hc (z • vA + x • vE + vB) (z • vA + x • vE + vB) = 0 →
    ∃ i, ∃ c : K, c • reps i = z • vA + x • vE + vB := by decide +kernel

theorem base_ok : ∃ c : K, c • reps base = vA := by decide +kernel

theorem pt'_surjective : Function.Surjective pt' := by
  intro p
  induction p using isoPts_ind with
  | h v hv hiso =>
  rcases F3.param isUnitaryInvolution_σ9.invol hiso with ⟨c, hc'⟩ | ⟨s, x, z, hvs, hw⟩
  · refine ⟨base, ?_⟩
    symm
    rw [pt', pt_eq_pt_iff]
    obtain ⟨c', hc''⟩ := base_ok
    refine ⟨c * c', ?_⟩
    rw [hc', mul_smul, hc'']
    rfl
  · change herm σ9 (z • vA + x • vE + vB) (z • vA + x • vE + vB) = 0 at hw
    rw [herm_eq] at hw
    obtain ⟨i, c, hci⟩ := cover x z hw
    refine ⟨i, ?_⟩
    symm
    rw [pt', pt_eq_pt_iff]
    refine ⟨s * c, ?_⟩
    rw [hvs, mul_smul, hci]
    rfl

/-- `Fin 28 ≃ Ω`. -/
noncomputable def eΩ : Fin 28 ≃ isoPts σ9 3 :=
  Equiv.ofBijective pt' ⟨pt'_injective, pt'_surjective⟩

theorem card_isoPts : Nat.card (isoPts σ9 3) = 28 := by
  rw [← Nat.card_congr eΩ, Nat.card_eq_fintype_card, Fintype.card_fin]

/-! ### The permutation representation -/

/-- `SU₃(3)` acting on `Fin 28`. -/
noncomputable def rhoM : SUid σ9 3 →* Equiv.Perm (Fin 28) where
  toFun x := (eΩ.trans (MulAction.toPerm x)).trans eΩ.symm
  map_one' := by ext i; simp
  map_mul' x y := by ext i; simp [mul_smul]

theorem rhoM_apply (x : SUid σ9 3) (i : Fin 28) : rhoM x i = eΩ.symm (x • eΩ i) := rfl

theorem rhoM_g (k : Fin 8) (i : Fin 28) : rhoM (g k) i = perm k i := by
  rw [rhoM_apply, Equiv.symm_apply_eq]
  exact (g_smul_pt' k i)

/-- Scalars in `SU₃(3)` are trivial (`d = 1`). -/
theorem scalar_trivial : ∀ u : K, u ^ 3 = 1 → cj9 u * u = 1 → u = 1 := by decide +kernel

theorem eq_one_of_mem_scalars {x : SUid σ9 3}
    (hx : x ∈ (StatedScalars (Fin 3) K).subgroupOf (SUid σ9 3)) : x = 1 := by
  rw [Subgroup.mem_subgroupOf, StatedScalars, MonoidHom.mem_range] at hx
  obtain ⟨u, hu⟩ := hx
  have hm : ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = Matrix.scalar (Fin 3) (u : K) := by
    rw [← hu, Matrix.GeneralLinearGroup.coe_scalar]
  have hdet := ((mem_SUid_iff σ9).mp x.2).1
  have hun := (mem_SUid.mp x.2).2
  rw [conjTr, map_σ9, hm] at hun
  rw [hm] at hdet
  have h3 : (u : K) ^ 3 = 1 := by simpa [Matrix.det_fin_three, Matrix.scalar_apply, pow_three] using hdet
  have h00 := congrFun (congrFun hun 0) 0
  simp [Matrix.mul_apply, Fin.sum_univ_three, Matrix.scalar_apply,
    Matrix.diagonal_apply] at h00
  have hu1 := scalar_trivial (u : K) h3 h00
  apply val_injective
  change ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = 1
  rw [hm, hu1, map_one]

theorem rhoM_injective : Function.Injective rhoM := by
  rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
  intro x hx
  rw [MonoidHom.mem_ker] at hx
  refine eq_one_of_mem_scalars (mem_scalars_of_smul_eq isUnitaryInvolution_σ9 le_rfl fun p => ?_)
  obtain ⟨i, rfl⟩ := eΩ.surjective p
  have := congrArg (fun π : Equiv.Perm (Fin 28) => π i) hx
  simp only [rhoM_apply, Equiv.Perm.coe_one, id_eq, Equiv.symm_apply_eq] at this
  exact this

/-- The `SL(2, 7)` partners. -/
theorem slg_ok : ∀ k i, L27.actPair (slg k) i = perm k i := by decide +kernel

theorem rhoM_g_eq (k : Fin 8) : rhoM (g k) = L27.rhoL (slg k) := by
  ext i; rw [rhoM_g, L27.rhoL_apply, slg_ok]

end CDCompact.U3OddConcrete.Q3
