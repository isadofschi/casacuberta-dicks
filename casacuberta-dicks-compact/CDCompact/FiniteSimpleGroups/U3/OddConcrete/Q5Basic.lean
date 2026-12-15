/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q5Data
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.TolMain
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Reach

/-!
# `SU₃(5)`: explicit frame, generators and isotropic points

Over `F25` with `σ25 = (·)⁵`: the frame `F5 = (vA, vE, vB)`, the Carmichael lifts
`g i ∈ SUid σ25 3`, words `wordSU`, and the bijection `Fin 126 ≃ isoPts σ25 3` (`pt'`).
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open

namespace CDCompact.U3OddConcrete.Q5

/-- The hermitian form, computably. -/
def hc (x y : Fin 3 → K) : K := cj25 (x 0) * y 0 + cj25 (x 1) * y 1 + cj25 (x 2) * y 2

theorem herm_eq (x y : Fin 3 → K) : herm σ25 x y = hc x y := by
  simp only [herm_def, Fin.sum_univ_three, σ25_apply, hc]

theorem map_σ25 (A : Matrix (Fin 3) (Fin 3) K) : A.map σ25 = A.map cj25 :=
  Matrix.ext fun i j => by rw [Matrix.map_apply, Matrix.map_apply, σ25_apply]

/-- An explicit matrix of `SU₃(5)`. -/
noncomputable def toSU (A : Matrix (Fin 3) (Fin 3) K) (hdet : A.det = 1)
    (hu : (A.map cj25)ᵀ * A = 1) : SUid σ25 3 :=
  ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero A (by rw [hdet]; exact one_ne_zero),
    mem_SUid.mpr ⟨hdet, by rw [conjTr, map_σ25]; exact hu⟩⟩

@[simp] theorem toSU_val (A : Matrix (Fin 3) (Fin 3) K) (hdet hu) :
    (((toSU A hdet hu : SUid σ25 3) : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = A := rfl

theorem val_injective : Function.Injective
    (fun x : SUid σ25 3 => ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)) :=
  fun _ _ h => Subtype.ext (Units.ext h)

theorem val_mul (x y : SUid σ25 3) :
    (((x * y : SUid σ25 3) : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) =
      ((x : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) * ((y : GL (Fin 3) K) : Matrix _ _ K) := rfl

theorem carm_det : ∀ k, (carm k).det = 1 := by
  intro k; rw [Matrix.det_fin_three]; revert k; decide +kernel

theorem carm_unit : ∀ k, ((carm k).map cj25)ᵀ * carm k = 1 := by decide +kernel

/-- The Carmichael lifts. -/
noncomputable def g (k : Fin 5) : SUid σ25 3 := toSU (carm k) (carm_det k) (carm_unit k)

theorem g_smul (k : Fin 5) (v : Fin 3 → K) : g k • v = carm k *ᵥ v := rfl

/-- Products of the Carmichael lifts. -/
noncomputable def wordSU (w : List (Fin 5)) : SUid σ25 3 := (w.map g).prod

/-- The matrix of a word. -/
def wordMat (w : List (Fin 5)) : Matrix (Fin 3) (Fin 3) K := (w.map carm).prod

theorem wordSU_val (w : List (Fin 5)) :
    ((wordSU w : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = wordMat w := by
  induction w with
  | nil => rfl
  | cons a w ih =>
    simp only [wordSU, wordMat, List.map_cons, List.prod_cons] at ih ⊢
    rw [val_mul, ih]; rfl

/-! ### The frame -/

theorem frame_herm : hc vA vA = 0 ∧ hc vB vB = 0 ∧ hc vA vB = 1 ∧ hc vB vA = 1 ∧
    hc vE vE = 1 ∧ hc vA vE = 0 ∧ hc vE vA = 0 ∧ hc vB vE = 0 ∧ hc vE vB = 0 := by
  decide +kernel

theorem frame_mul : (Matrix.of fun i k => ![vA, vE, vB] k i) *
    (Matrix.of fun k j => cj25 (![vB, vE, vA] k j)) = 1 := by decide +kernel

theorem frame_det : (Matrix.of fun i j => ![vA, vE, vB] j i).det ≠ 0 := by
  rw [Matrix.det_fin_three]; decide +kernel

theorem frame_expand (v : Fin 3 → K) :
    v = herm σ25 vB v • vA + herm σ25 vE v • vE + herm σ25 vA v • vB := by
  funext i
  have h := congrArg (fun M => (M *ᵥ v) i) frame_mul
  simp only [one_mulVec] at h
  rw [← h]
  simp only [herm_eq, hc, mulVec, dotProduct, Fin.sum_univ_three, Matrix.mul_apply, Matrix.of_apply,
    Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons]
  ring

/-- The hyperbolic frame of `SU₃(5)`. -/
noncomputable def F5 : Frame σ25 where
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

/-! ### Normalized vectors and the isotropic points -/

/-- Scale the first nonzero coordinate to `1`. -/
def nrm (v : Fin 3 → K) : Fin 3 → K :=
  if v 0 ≠ 0 then (v 0)⁻¹ • v else if v 1 ≠ 0 then (v 1)⁻¹ • v else (v 2)⁻¹ • v

theorem nrm_spec {v : Fin 3 → K} (hv : v ≠ 0) : ∃ c : K, c ≠ 0 ∧ nrm v = c • v := by
  unfold nrm
  split_ifs with h0 h1
  · exact ⟨_, inv_ne_zero h0, rfl⟩
  · exact ⟨_, inv_ne_zero h1, rfl⟩
  · refine ⟨_, inv_ne_zero fun h2 => hv ?_, rfl⟩
    push Not at h0 h1
    funext i; fin_cases i <;> simp_all

theorem nrm_smul {v : Fin 3 → K} {c : K} (hc : c ≠ 0) : nrm (c • v) = nrm v := by
  unfold nrm
  simp only [Pi.smul_apply, smul_eq_mul, ne_eq, mul_eq_zero, hc, false_or]
  split_ifs <;> rw [smul_smul, _root_.mul_inv_rev, mul_assoc, inv_mul_cancel₀ hc, mul_one]

theorem reps_ok : ∀ i, reps i ≠ 0 ∧ hc (reps i) (reps i) = 0 ∧ nrm (reps i) = reps i := by
  decide +kernel

/-- The `i`-th isotropic point. -/
noncomputable def pt' (i : Fin 126) : isoPts σ25 3 :=
  pt (reps i) (reps_ok i).1 (by rw [herm_eq]; exact (reps_ok i).2.1)

theorem pt_eq_of_nrm {v w : Fin 3 → K} (hv : v ≠ 0) (hw : w ≠ 0) (hv' hw')
    (h : w = nrm v) : pt (σ := σ25) v hv hv' = pt w hw hw' := by
  obtain ⟨c, hc, hcv⟩ := nrm_spec hv
  rw [pt_eq_pt_iff]
  exact ⟨c⁻¹, by rw [h, hcv, smul_smul, inv_mul_cancel₀ hc, one_smul]⟩

theorem perm_ok : ∀ k i, reps (perm k i) = nrm (carm k *ᵥ reps i) := by decide +kernel

theorem g_smul_pt' (k : Fin 5) (i : Fin 126) : g k • pt' i = pt' (perm k i) := by
  rw [pt', pt', smul_pt]
  exact pt_eq_of_nrm _ _ _ _ (perm_ok k i)

theorem reps_inj : ∀ i j, reps i = reps j → i = j := by decide +kernel

theorem pt'_injective : Function.Injective pt' := by
  intro i j h
  obtain ⟨c, hc⟩ := (pt_eq_pt_iff _ _ _ _).mp h
  have hc0 : c ≠ 0 := by
    rintro rfl; rw [zero_smul] at hc; exact (reps_ok i).1 hc.symm
  apply reps_inj
  rw [← (reps_ok i).2.2, ← (reps_ok j).2.2, ← hc, nrm_smul hc0]

theorem cover : ∀ x z : K, hc (z • vA + x • vE + vB) (z • vA + x • vE + vB) = 0 →
    ∃ i, reps i = nrm (z • vA + x • vE + vB) := by decide +kernel

theorem base_ok : reps base = vA := by decide +kernel

theorem vA_ne : vA ≠ 0 := by decide

theorem pt'_surjective : Function.Surjective pt' := by
  intro p
  induction p using isoPts_ind with
  | h v hv hiso =>
  rcases F5.param isUnitaryInvolution_σ25.invol hiso with ⟨c, hc'⟩ | ⟨s, x, z, hvs, hw⟩
  · refine ⟨base, ?_⟩
    symm
    rw [pt', pt_eq_pt_iff]
    refine ⟨c, ?_⟩
    rw [hc', base_ok]
    rfl
  · change herm σ25 (z • vA + x • vE + vB) (z • vA + x • vE + vB) = 0 at hw
    rw [herm_eq] at hw
    obtain ⟨i, hi⟩ := cover x z hw
    have hw0 : z • vA + x • vE + vB ≠ 0 := by
      intro h0; rw [h0] at hi; exact (reps_ok i).1 (by rw [hi]; simp [nrm])
    obtain ⟨c, hc0, hcw⟩ := nrm_spec hw0
    refine ⟨i, ?_⟩
    symm
    rw [pt', pt_eq_pt_iff]
    refine ⟨s * c⁻¹, ?_⟩
    rw [hvs, hi, hcw, mul_smul, smul_smul c⁻¹, inv_mul_cancel₀ hc0, one_smul]
    rfl

/-- `Fin 126 ≃ Ω`. -/
noncomputable def eΩ : Fin 126 ≃ isoPts σ25 3 :=
  Equiv.ofBijective pt' ⟨pt'_injective, pt'_surjective⟩

theorem card_isoPts : Nat.card (isoPts σ25 3) = 126 := by
  rw [← Nat.card_congr eΩ, Nat.card_eq_fintype_card, Fintype.card_fin]

end CDCompact.U3OddConcrete.Q5
