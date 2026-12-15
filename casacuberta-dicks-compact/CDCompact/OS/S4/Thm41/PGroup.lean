/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Theorem
import CDCompact.Shared.AlgebraicTopology.Smith.EdgeBoundary
import CDCompact.OS.S4.Thm41.IntegralDimTwo

/-!
# [OS02, Thm. 4.1] for `p`-groups

**Theorem** (`CDCompact.Smith.smith_integral`). Let a finite group act admissibly on a
CW complex `C` of dimension `≤ 2`, and let `P` be a `p`-subgroup. If `C` is acyclic over `ℤ`,
then so is the fixed set `C^P`.

This is the `p`-group case of [OS02, Thm. 4.1]: "`X^P` is
`ℤ/p`-acyclic by Smith theory and homologically `1`-dimensional by [OS02, Lemma 1.6], hence
`ℤ`-acyclic". The proof is the chain-level `PermComplex.fixExact_int_of_dimTwo` applied to the
cellular `G`-complex over `ℤ`. Its one cellular input is that the boundary of a `1`-cell is a
difference of two `0`-cells (`cellularBoundaryColumn_zero_eq`).
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X]

variable {C : Set X} {G : Type} [Group G] [MulAction G C]

section Generic

variable [CWComplex C]

/-- The integral Smith theorem for a CW structure on which the action carries characteristic
maps to characteristic maps. -/
theorem smith_integral_of_charEquivariant [Finite G] {p : ℕ} [Fact p.Prime]
    (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm) (hdim : DimLE C 2)
    (P : Subgroup G) {m : ℕ} (hP : Nat.card P = p ^ m) (hC : IsAcyclic C) :
    IsAcyclic (CDCompact.fixedSet P C) := by
  have hex : (cellPermComplex hadm ℤ hc).Exact := (exact_cd_iff ℤ).mpr hC
  have hb5 : (cellPermComplex hadm ℤ hc).Bounded 5 := by
    intro n hn
    obtain ⟨n', rfl⟩ : ∃ n', n = n' + 2 := ⟨n - 2, by omega⟩
    exact hdim n' (by omega)
  have hfix := PermComplex.fixExact_int_of_dimTwo (C := cellPermComplex hadm ℤ hc)
    (show IsEmpty PEmpty from inferInstance) hb5 hex hP PUnit.unit (fun _ => rfl)
    (fun v => cd_one_single (k := ℤ) v 1)
    (fun e => by
      obtain ⟨a, b, h⟩ := cellularBoundaryColumn_zero_eq e
      exact ⟨a, b, by
        change cd C ℤ 2 (single e 1) = _
        rw [cd_succ_succ_single, one_smul, h]⟩)
    hb5
  have hE := exactAt_fixedSubcomplex_of_fixExact hc P hfix
  exact (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm P : Set X))).mp hE

end Generic

section Reoriented

variable [I : CWComplex C] (hadm : IsAdmissibleAction G C)

include hadm in
/-- **Integral Smith theorem in dimension `≤ 2`**. For an admissible
action of a finite group on an acyclic CW complex of dimension `≤ 2`, the fixed set of every
`p`-subgroup is acyclic. -/
theorem smith_integral [Finite G] {p : ℕ} [Fact p.Prime] (hdim : DimLE C 2)
    (P : Subgroup G) {m : ℕ} (hP : Nat.card P = p ^ m) (hC : IsAcyclic C) :
    IsAcyclic (CDCompact.fixedSet P C) :=
  @smith_integral_of_charEquivariant X _ _ C G _ _ (reoriented hadm) _ p _
    (isAdmissible_reoriented hadm) (charEquivariant_reoriented hadm) hdim P m hP hC

end Reoriented

/-- **[OS02, Thm. 4.1] for `p`-groups** (first step). -/
theorem segevAcyclicFixedSet_pGroup [CWComplex C] (hadm : IsAdmissibleAction G C) [Finite G]
    {p : ℕ} [Fact p.Prime] {m : ℕ} (hG : Nat.card G = p ^ m) (hdim : DimLE C 2)
    (hC : IsAcyclic C) :
    (CDCompact.fixedSet (⊤ : Subgroup G) C = ∅ ∨ IsAcyclic (CDCompact.fixedSet (⊤ : Subgroup G) C)) ∧
      (Group.IsSolvable G → IsAcyclic (CDCompact.fixedSet (⊤ : Subgroup G) C)) := by
  have h := smith_integral hadm hdim ⊤ (m := m) (by rw [Subgroup.card_top, hG]) hC
  exact ⟨Or.inr h, fun _ => h⟩

end CDCompact.Smith
