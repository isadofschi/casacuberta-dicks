/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Q3Basic

/-!
# `U₃(3)`: the maximal `L₂(7)` and its two classes of `S₄`

`X = ⟨g k⟩ ≤ SU₃(3)`:
* `X` is transitive on the `28` isotropic points and `|X| = 168` (`card_X`), with
  `X ≅ PSL(2, 7)` through the permutation representations on `28` points (`X_equiv`);
* `X` is maximal (`isCoatom_X`), by the transitive-overgroup lemma (`Frame.eq_or_top_of_le`);
* `KK = ⟨g 4, g 5⟩` and `KK' = ⟨g 6, g 7⟩ = ghat KK ghat⁻¹` have order `24` (index `7` in `X`)
  and are not conjugate in `X` (`not_conj_X`, by `decide` over `SL(2, 7)`).
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary Matrix CFSG.Open
open scoped MatrixGroups

namespace CDCompact.U3OddConcrete.Q3

/-- The maximal `L₂(7)`. -/
noncomputable def X : Subgroup (SUid σ9 3) := Subgroup.closure (Set.range g)

theorem g_mem (k : Fin 8) : g k ∈ X := Subgroup.subset_closure ⟨k, rfl⟩

/-! ### Transitivity -/

theorem reach_univ : reach perm {base} 6 = Finset.univ := by decide +kernel

theorem exists_smul_base {H : Subgroup (SUid σ9 3)} (hXH : X ≤ H) (i : Fin 28) :
    ∃ x ∈ H, x • pt' base = pt' i := by
  refine mem_of_mem_reach (f := perm) (s := {base})
    (P := fun j => ∃ x ∈ H, x • pt' base = pt' j) ?_ ?_ 6 i (by rw [reach_univ]; simp)
  · intro j hj
    rw [Finset.mem_singleton] at hj
    subst hj
    exact ⟨1, H.one_mem, one_smul _ _⟩
  · rintro k j ⟨x, hx, hxj⟩
    exact ⟨g k * x, H.mul_mem (hXH (g_mem k)) hx, by rw [mul_smul, hxj, g_smul_pt']⟩

theorem isPretransitive {H : Subgroup (SUid σ9 3)} (hXH : X ≤ H) :
    MulAction.IsPretransitive H (isoPts σ9 3) := by
  refine ⟨fun p q => ?_⟩
  obtain ⟨i, rfl⟩ := pt'_surjective p
  obtain ⟨j, rfl⟩ := pt'_surjective q
  obtain ⟨x, hx, hxi⟩ := exists_smul_base hXH i
  obtain ⟨y, hy, hyj⟩ := exists_smul_base hXH j
  refine ⟨⟨y * x⁻¹, H.mul_mem hy (H.inv_mem hx)⟩, ?_⟩
  change (y * x⁻¹) • pt' i = pt' j
  rw [mul_smul, ← hxi, inv_smul_smul, hyj]

/-! ### Orders -/

theorem tmat_det : tmat.det = 1 := by rw [Matrix.det_fin_three]; decide +kernel

theorem tmat_unit : (tmat.map cj9)ᵀ * tmat = 1 := by decide +kernel

/-- Seven elements of the stabilizer of `⟨vA⟩` (the first six in `X`). -/
def L7 : Fin 7 → Matrix (Fin 3) (Fin 3) K :=
  ![1, gens 2, gens 2 * gens 2, gens 3, gens 3 * gens 2, gens 3 * gens 2 * gens 2, tmat]

theorem L7_inj : ∀ i j, L7 i = L7 j → i = j := by decide +kernel

noncomputable def E7 : Fin 7 → SUid σ9 3 :=
  ![1, g 2, g 2 * g 2, g 3, g 3 * g 2, g 3 * g 2 * g 2, toSU tmat tmat_det tmat_unit]

theorem E7_val (i : Fin 7) : ((E7 i : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = L7 i := by
  fin_cases i <;> rfl

theorem E7_mem_X (i : Fin 7) (hi : (i : ℕ) < 6) : E7 i ∈ X := by
  fin_cases i
  · exact X.one_mem
  · exact g_mem 2
  · exact X.mul_mem (g_mem 2) (g_mem 2)
  · exact g_mem 3
  · exact X.mul_mem (g_mem 3) (g_mem 2)
  · exact X.mul_mem (X.mul_mem (g_mem 3) (g_mem 2)) (g_mem 2)
  · simp at hi

theorem base_fix : perm 2 base = base ∧ perm 3 base = base ∧
    ∃ c : K, c • reps base = tmat *ᵥ reps base := by decide +kernel

theorem E7_fix (i : Fin 7) : E7 i • pt' base = pt' base := by
  have h2 : g 2 • pt' base = pt' base := by rw [g_smul_pt', base_fix.1]
  have h3 : g 3 • pt' base = pt' base := by rw [g_smul_pt', base_fix.2.1]
  fin_cases i
  · exact one_smul _ _
  · exact h2
  · show (g 2 * g 2) • pt' base = pt' base
    rw [mul_smul, h2, h2]
  · exact h3
  · show (g 3 * g 2) • pt' base = pt' base
    rw [mul_smul, h2, h3]
  · show (g 3 * g 2 * g 2) • pt' base = pt' base
    rw [mul_smul, mul_smul, h2, h2, h3]
  · show toSU tmat tmat_det tmat_unit • pt' base = pt' base
    rw [pt', smul_pt, pt_eq_pt_iff]
    exact base_fix.2.2

/-- `|H| ≥ 28 n` for a transitive `H` containing `n` of the `E7 i` in the point stabilizer. -/
theorem card_ge {H : Subgroup (SUid σ9 3)} (htr : MulAction.IsPretransitive H (isoPts σ9 3))
    (n : ℕ) (hn : n ≤ 7) (hmem : ∀ i : Fin 7, (i : ℕ) < n → E7 i ∈ H) :
    28 * n ≤ Nat.card H := by
  haveI := htr
  have horb : MulAction.orbit H (pt' base) = Set.univ := MulAction.orbit_eq_univ H _
  rw [← (MulAction.stabilizer H (pt' base)).index_mul_card, MulAction.index_stabilizer, horb,
    Set.ncard_univ, card_isoPts]
  refine Nat.mul_le_mul_left _ ?_
  have : Finite (MulAction.stabilizer H (pt' base)) := inferInstance
  let f : Fin n → MulAction.stabilizer H (pt' base) := fun i =>
    ⟨⟨E7 ⟨i, by omega⟩, hmem _ i.2⟩, E7_fix _⟩
  have hf : Function.Injective f := by
    intro i j hij
    have h := congrArg (fun x : MulAction.stabilizer H (pt' base) =>
      (((x : H) : SUid σ9 3) : GL (Fin 3) K)) hij
    have h' := congrArg Units.val h
    simp only [f, E7_val] at h'
    exact Fin.ext (by simpa using congrArg Fin.val (L7_inj _ _ h'))
  have h := Nat.card_le_card_of_injective f hf
  rwa [Nat.card_eq_fintype_card, Fintype.card_fin] at h

/-- `X` embeds in `PSL(2, 7)` (on `28` points). -/
theorem map_X_le : X.map rhoM ≤ L27.rhoL.range := by
  rw [X, MonoidHom.map_closure, Subgroup.closure_le]
  rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
  exact ⟨slg k, (rhoM_g_eq k).symm⟩

theorem card_X : Nat.card X = 168 := by
  apply le_antisymm
  · rw [Nat.card_congr (X.equivMapOfInjective rhoM rhoM_injective).toEquiv,
      ← L27.card_range_rhoL]
    exact Subgroup.card_le_of_le map_X_le
  · exact card_ge (isPretransitive le_rfl) 6 (by norm_num) E7_mem_X

theorem map_X_eq : X.map rhoM = L27.rhoL.range := by
  refine Subgroup.eq_of_le_of_card_ge map_X_le ?_
  rw [L27.card_range_rhoL, ← Nat.card_congr (X.equivMapOfInjective rhoM rhoM_injective).toEquiv,
    card_X]

/-- **`X ≅ L₂(7)`.** -/
noncomputable def X_equiv : haveI : Fact (Nat.Prime 7) := ⟨by decide⟩
    X ≃* PSL(2, GaloisField 7 1) :=
  ((X.equivMapOfInjective rhoM rhoM_injective).trans (MulEquiv.subgroupCongr map_X_eq)).trans
    (L27.pslEquivRange.symm.trans L27.pslE)

theorem card_top : 196 ≤ Nat.card (⊤ : Subgroup (SUid σ9 3)) :=
  card_ge (isPretransitive le_top) 7 le_rfl fun _ _ => Subgroup.mem_top _

theorem X_ne_top : X ≠ ⊤ := by
  intro h
  have := card_top
  rw [← h, card_X] at this
  omega

/-! ### Maximality (TOL) -/

theorem hQ : F3.IsQ (g 2) x0 := by
  have h : gens 2 *ᵥ vA = vA ∧ gens 2 *ᵥ vE = vE + x0 • vA := by decide +kernel
  exact ⟨h.1, h.2⟩

theorem x0_ne : x0 ≠ 0 := by decide

theorem hcyc : ∀ c c' : K, c ≠ 0 → c + σ9 c = 0 → c' + σ9 c' = 0 →
    ∃ n : ℕ, c' = (n : K) * c := by
  have h : ∀ c c' : K, c ≠ 0 → c + cj9 c = 0 → c' + cj9 c' = 0 →
      ∃ n : Fin 3, c' = ((n : ℕ) : K) * c := by decide +kernel
  intro c c' hc hc1 hc2
  rw [σ9_apply] at hc1 hc2
  obtain ⟨n, hn⟩ := h c c' hc hc1 hc2
  exact ⟨n, hn⟩

theorem h3 : ∃ s : K, s ≠ 0 ∧ σ9 s * s ≠ 1 :=
  ⟨⟨1, 1⟩, by decide, by rw [σ9_apply]; decide⟩

theorem card_N1 : Nat.card {x : K // σ9 x * x0 = σ9 x0 * x} = 3 := by
  rw [Nat.card_congr (Equiv.subtypeEquivRight (q := fun x => cj9 x * x0 = cj9 x0 * x)
    (fun x => by rw [σ9_apply, σ9_apply])), Nat.card_eq_fintype_card]
  decide +kernel

theorem card_N2 : Nat.card {l : Kˣ // σ9 ((l : K) ^ 2 / σ9 l) = (l : K) ^ 2 / σ9 l} ≤ 2 := by
  have h : Fintype.card {l : K // l ≠ 0 ∧ cj9 (l ^ 2 / cj9 l) = l ^ 2 / cj9 l} = 2 := by
    decide +kernel
  refine le_trans (Nat.card_le_card_of_injective (β := {l : K // l ≠ 0 ∧
      cj9 (l ^ 2 / cj9 l) = l ^ 2 / cj9 l}) (fun l => ⟨(l.1 : K), l.1.ne_zero, by
    have := l.2; rwa [σ9_apply, σ9_apply] at this⟩) fun l m hlm => ?_) (le_of_eq ?_)
  · exact Subtype.ext (Units.ext (congrArg Subtype.val hlm))
  · rw [Nat.card_eq_fintype_card]; exact h

/-- **`L₂(7)` is maximal in `U₃(3)`.** -/
theorem isCoatom_X : IsCoatom X := by
  refine ⟨X_ne_top, fun H hlt => ?_⟩
  have hcard : Nat.card (isoPts σ9 3) * (Nat.card {x : K // σ9 x * x0 = σ9 x0 * x} *
      Nat.card {l : Kˣ // σ9 ((l : K) ^ 2 / σ9 l) = (l : K) ^ 2 / σ9 l}) ≤ Nat.card X := by
    rw [card_isoPts, card_N1, card_X]
    have := card_N2
    calc 28 * (3 * Nat.card {l : Kˣ // σ9 ((l : K) ^ 2 / σ9 l) = (l : K) ^ 2 / σ9 l})
        ≤ 28 * (3 * 2) := by gcongr
      _ = 168 := by norm_num
  rcases F3.eq_or_top_of_le isUnitaryInvolution_σ9 hcyc h3 hlt.le (isPretransitive le_rfl)
    (g_mem 2) x0_ne hQ hcard with h | h
  · exact absurd h (ne_of_gt hlt)
  · exact h

end CDCompact.U3OddConcrete.Q3
