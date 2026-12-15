/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ru.RuRels
import CDCompact.Shared.GroupTheory.Perm.Diagonal
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import CDCompact.FiniteSimpleGroups.WitnessFree.Simple
import CFSG.Alternating.Multipliers.Carmichael

/-!
# `Ru` on `4060` points: the subgroups `K i ≅ A₈`

Part 3 of `Ru/RuFour.lean` (see its docstring): the map
`ψ : A₈ →* Perm (Fin 4060)` (AxiomMath `isPresentation_carmichael 6`, vendored), `K1 = ψ.range ≅ A₈`,
its `280`-point orbit `O`, the conjugates `K i`, which have no witness-free simple quotient and
are proper (`Ru.a` moves `g i O`), and the join `Sp` of the triple intersections.
-/

namespace CDCompact.Ru4060

open TauCeti TauCeti.Sporadic Equiv MulAction
open CFSG.Alternating.Multipliers CFSG.LieType.Multipliers CFSG.LocalAnalysis.ComponentInitial

/-! ### The subgroup `K1 ≅ A₈` -/

/-- The Carmichael generators `(0 1 k+2)` of `A₈`. -/
abbrev ca : Fin 6 → alternatingGroup (Fin 8) := altThreeCycle (n := 6)

theorem hrel : ∀ r ∈ wordSet (carmichaelWords 6), FreeGroup.lift A r = 1 :=
  lift_carmichaelWords_eq_one A_cube A_sq

theorem hP : IsPresentation ca (wordSet (carmichaelWords 6)) := isPresentation_carmichael 6

/-- `A₈ ≅ ⟨x_i | x_i³, (x_i x_j)²⟩` (Carmichael). -/
noncomputable def presEquiv : alternatingGroup (Fin 8) ≃*
    FreeGroup (Fin 6) ⧸ Subgroup.normalClosure (wordSet (carmichaelWords 6)) :=
  (QuotientGroup.quotientKerEquivOfSurjective _ hP.lift_surjective).symm.trans
    (QuotientGroup.quotientMulEquivOfEq hP.ker_lift)

/-- `A₈` mapped into `Perm (Fin 4060)`. -/
noncomputable def ψ : alternatingGroup (Fin 8) →* Perm (Fin 4060) :=
  (PresentedGroup.toGroup hrel).comp presEquiv.toMonoidHom

/-- The subgroup `K1 ≅ A₈`: the image of `ψ`. -/
noncomputable def K1 : Subgroup (Perm (Fin 4060)) := ψ.range

theorem K1_eq : K1 = Subgroup.closure (Set.range A) := by
  have hc : (⇑(PresentedGroup.toGroup hrel) ∘ PresentedGroup.of) = A :=
    funext fun i ↦ PresentedGroup.toGroup.of hrel
  have h1 : K1 = (PresentedGroup.toGroup hrel).range := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      exact ⟨presEquiv x, rfl⟩
    · rintro ⟨x, rfl⟩
      refine ⟨presEquiv.symm x, ?_⟩
      show PresentedGroup.toGroup hrel (presEquiv (presEquiv.symm x)) = _
      exact congrArg (PresentedGroup.toGroup hrel) (presEquiv.apply_symm_apply x)
  rw [h1, MonoidHom.range_eq_map, ← PresentedGroup.closure_range_of, MonoidHom.map_closure,
    ← Set.range_comp, hc]

theorem A_mem (k : Fin 6) : A k ∈ K1 := K1_eq ▸ Subgroup.subset_closure ⟨k, rfl⟩

theorem A0_mem : A0 ∈ K1 := A_mem 0

theorem A1_mem : A1 ∈ K1 := A_mem 1

theorem A2_mem : A2 ∈ K1 := A_mem 2

theorem A3_mem : A3 ∈ K1 := A_mem 3

theorem A4_mem : A4 ∈ K1 := A_mem 4

theorem A5_mem : A5 ∈ K1 := A_mem 5
theorem K1_ne_bot : K1 ≠ ⊥ := by
  intro h
  have : A0 ∈ (⊥ : Subgroup (Perm (Fin 4060))) := h ▸ A0_mem
  rw [Subgroup.mem_bot] at this
  revert this
  decide +kernel

instance : IsSimpleGroup (alternatingGroup (Fin 8)) :=
  alternatingGroup.isSimpleGroup (by simp)

/-- **`K1 ≅ A₈`**: `A₈` is simple, so its nontrivial image `K1` is isomorphic to it. -/
theorem nonempty_K1_equiv : Nonempty (K1 ≃* alternatingGroup (Fin 8)) := by
  obtain ⟨eK⟩ := Perm.nonempty_mulEquiv_range_of_isSimpleGroup ψ K1_ne_bot
  exact ⟨eK.symm⟩

theorem K1_le_P : K1 ≤ Ru := by
  rw [K1_eq, Subgroup.closure_le]
  rintro _ ⟨k, rfl⟩
  fin_cases k
  exacts [A0_memP, A1_memP, A2_memP, A3_memP, A4_memP, A5_memP]

/-! ### The `280`-point orbit of `K1` -/

/-- Membership in the `280`-point orbit `O` of `K1`. -/
def inO (x : Fin 4060) : Bool := (maskO >>> x.val) % 2 == 1

/-- The permutations preserving `O` setwise. -/
def stabO : Subgroup (Perm (Fin 4060)) where
  carrier := {σ | ∀ x, inO (σ x) = inO x}
  mul_mem' {σ τ} hσ hτ x := by
    have h1 : ∀ x, inO (σ x) = inO x := hσ
    have h2 : ∀ x, inO (τ x) = inO x := hτ
    rw [Perm.mul_apply, h1, h2]
  one_mem' _ := rfl
  inv_mem' {σ} hσ x := by
    have h1 : ∀ x, inO (σ x) = inO x := hσ
    rw [← h1 (σ⁻¹ x)]
    simp

theorem mem_stabO (σ : Perm (Fin 4060)) : σ ∈ stabO ↔ ∀ x, inO (σ x) = inO x := Iff.rfl

/-- A statement about all `4060` points, checked as `58 × 70` rows (as in TauCeti's `Ru`) to keep
the kernel's recursion shallow. -/
theorem forall_rows {P : Fin 4060 → Prop}
    (h : ∀ q : Fin 58, ∀ r : Fin 70, P (finProdFinEquiv (q, r))) : ∀ x, P x :=
  (finProdFinEquiv (m := 58) (n := 70)).forall_congr_right.mp (Prod.forall.mpr h)

theorem A0_stabO : A0 ∈ stabO :=
  (mem_stabO A0).2 (forall_rows (P := fun x ↦ inO (A0 x) = inO x) (by decide +kernel))

theorem A1_stabO : A1 ∈ stabO :=
  (mem_stabO A1).2 (forall_rows (P := fun x ↦ inO (A1 x) = inO x) (by decide +kernel))

theorem A2_stabO : A2 ∈ stabO :=
  (mem_stabO A2).2 (forall_rows (P := fun x ↦ inO (A2 x) = inO x) (by decide +kernel))

theorem A3_stabO : A3 ∈ stabO :=
  (mem_stabO A3).2 (forall_rows (P := fun x ↦ inO (A3 x) = inO x) (by decide +kernel))

theorem A4_stabO : A4 ∈ stabO :=
  (mem_stabO A4).2 (forall_rows (P := fun x ↦ inO (A4 x) = inO x) (by decide +kernel))

theorem A5_stabO : A5 ∈ stabO :=
  (mem_stabO A5).2 (forall_rows (P := fun x ↦ inO (A5 x) = inO x) (by decide +kernel))

theorem A_stabO : ∀ k, A k ∈ stabO := by
  intro k
  fin_cases k
  exacts [A0_stabO, A1_stabO, A2_stabO, A3_stabO, A4_stabO, A5_stabO]

theorem K1_le_stabO : K1 ≤ stabO := by
  rw [K1_eq, Subgroup.closure_le]
  rintro _ ⟨k, rfl⟩
  exact A_stabO k

/-! ### The four subgroups -/

/-- `g i` conjugates `K1` to `K i` (`g 0 = 1`). -/
def g : Fin 4 → Perm (Fin 4060) := ![1, C1, C2, C3]

theorem g_mem (i : Fin 4) : g i ∈ Ru := by
  fin_cases i
  exacts [one_mem _, C1_mem, C2_mem, C3_mem]

/-- `Ga = Ru.a` moves the set `g i O`: it maps a point of `g i O` out of it. -/
theorem moves : ∀ i : Fin 4, ¬ ∀ x, inO ((g i)⁻¹ (Ga x)) = inO ((g i)⁻¹ x) := by
  intro i h
  fin_cases i
  · exact absurd (h 8) (by decide +kernel)
  · exact absurd (h 5) (by decide +kernel)
  · exact absurd (h 47) (by decide +kernel)
  · exact absurd (h 40) (by decide +kernel)

/-- The conjugate `g i K1 (g i)⁻¹`. -/
noncomputable def Kp (i : Fin 4) : Subgroup (Perm (Fin 4060)) :=
  K1.map (MulAut.conj (g i)).toMonoidHom

theorem Kp_le (i : Fin 4) : Kp i ≤ Ru := by
  rintro _ ⟨k, hk, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  exact mul_mem (mul_mem (g_mem i) (K1_le_P hk)) (inv_mem (g_mem i))

theorem mem_Kp (j : Fin 4) {w : Perm (Fin 4060)} (hw : w ∈ K1) : g j * w * (g j)⁻¹ ∈ Kp j :=
  ⟨w, hw, by simp [MulAut.conj_apply]⟩

theorem Kp_pres (i : Fin 4) : ∀ k ∈ Kp i, ∀ x, inO ((g i)⁻¹ (k x)) = inO ((g i)⁻¹ x) := by
  rintro _ ⟨w, hw, rfl⟩ x
  have := K1_le_stabO hw ((g i)⁻¹ x)
  simpa [MulAut.conj_apply, Perm.mul_apply] using this

/-- The four subgroups of `Ru`. -/
noncomputable def K (i : Fin 4) : Subgroup Ru := (Kp i).subgroupOf Ru

/-- `K i ≅ A₈`. -/
noncomputable def equivA8 (i : Fin 4) : K i ≃* alternatingGroup (Fin 8) :=
  (Subgroup.subgroupOfEquivOfLe (Kp_le i)).trans
    ((K1.equivMapOfInjective _ fun _ _ h ↦ (MulAut.conj (g i)).injective h).symm.trans
      nonempty_K1_equiv.some)

/-- No quotient of `K i ≅ A₈` is witness-free simple: `A₈` contains the witness
`c = (0 1 2 3)(4 5)`, `t = (0 3)(1 2)`, `r = (0 1 2)`. -/
theorem noWitnessFreeQuotient_K (i : Fin 4) :
    ∀ (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N) := by
  have h := killsWitnessFree_range_alternating (by norm_num) (equivA8 i).symm.toMonoidHom
    (swap 0 1 * swap 1 2 * swap 2 3 * swap 4 5) (swap 0 3 * swap 1 2) (swap 0 1 * swap 1 2)
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by simp [Perm.mem_alternatingGroup, Perm.sign_mul])
    (by decide) (by decide) (by decide) (by decide) (by decide) (by decide)
  rw [MonoidHom.range_eq_top.2 (equivA8 i).symm.surjective] at h
  exact noWitnessFreeQuotient_of_killsWitnessFree_top h

theorem K_ne_top (i : Fin 4) : K i ≠ ⊤ := by
  intro h
  have : (⟨Ga, Ga_mem⟩ : Ru) ∈ K i := h ▸ Subgroup.mem_top _
  rw [K, Subgroup.mem_subgroupOf] at this
  exact moves i (Kp_pres i _ this)

/-! ### The triple intersections generate `Ru` -/

/-- The join of the triple intersections, inside `Perm (Fin 4060)`. -/
noncomputable def Sp : Subgroup (Perm (Fin 4060)) :=
  (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map Ru.subtype

theorem mem_Sp {h : Perm (Fin 4060)} (i : Fin 4) (hK : ∀ j, j ≠ i → h ∈ Kp j) : h ∈ Sp := by
  obtain ⟨j, hj⟩ : ∃ j : Fin 4, j ≠ i := ⟨i + 1, by fin_cases i <;> decide⟩
  exact ⟨⟨h, Kp_le j (hK j hj)⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hji ↦ Subgroup.mem_subgroupOf.2 (hK j hji)), rfl⟩

end CDCompact.Ru4060
