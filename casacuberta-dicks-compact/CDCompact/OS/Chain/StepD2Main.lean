/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.StepD2

/-!
# The `d = 2` step of [OS02, Prop. 1.8]: main statement

`step2_fixExact`: under the hypotheses of `StepD2`, there are `a` loops at `v₀` and finitely many
`H`-fixed closed walks `γ t` at `v₀` in the extended graph such that attaching `2`-cells of type
`G/H` along them makes `K^H` exact. The data is returned explicitly, so that the other invariants
of the construction (unchanged fixed parts of non-subconjugate subgroups, stabilizers and
finiteness of the new cells) can be read off from `CombAttach`.
-/

open Finsupp MulAction Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb

open CDCompact.ChainComplex

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G] (K : CombComplex G) (H : Subgroup G) (v₀ : K.V)
  (hv : ∀ h ∈ H, h • v₀ = v₀)
/-- **The `d = 2` step with a prescribed number `a` of loops**, given that `H_1` is free after
attaching them; the `2`-cell orbits are indexed by a basis of that `H_1`. -/
theorem step2_fixExact_of_basis (P : K.V → List (K.E × Bool))
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1)
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    [Module.Finite (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3)] (a : ℕ)
    (hfree : Module.Free (MonoidAlgebra ℤ (WH H))
      (HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3)) :
    ∃ (κ : Type) (_ : Finite κ)
      (_ : Module.Basis κ (MonoidAlgebra ℤ (WH H))
        (HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3))
      (γ : κ → List ((attachLoops K H a v₀ hv).E × Bool))
      (hγ : ∀ t, ∀ p ∈ γ t, ∀ h ∈ H, h • p.1 = p.1)
      (hw : ∀ t, IsWalk (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀ (γ t))
      (hcl : ∀ t, walkEnd (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀ (γ t) = v₀),
      (attachCells (attachLoops K H a v₀ hv) H κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm.FixExact
        (H : Set G) := by
  set K₁ := attachLoops K H a v₀ hv
  -- `M₁` is finitely generated, hence has a finite basis
  have hfin1 : Module.Finite (MonoidAlgebra ℤ (WH H)) (HomC (K₁.perm.weyl H).dG 3) :=
    Module.Finite.equiv (psiEquiv K H a v₀ hv)
  let κ := Module.Free.ChooseBasisIndex (MonoidAlgebra ℤ (WH H)) (HomC (K₁.perm.weyl H).dG 3)
  let b := Module.Free.chooseBasis (MonoidAlgebra ℤ (WH H)) (HomC (K₁.perm.weyl H).dG 3)
  have hκ : Finite κ := Module.Finite.finite_basis b
  -- walk representatives
  have hP₁ := paths_loops K H a v₀ hv hP
  choose γ hγcl hγfix hγmem hγcls using fun t : κ => exists_walk_of_cls K₁ H v₀ _ hP₁ (b t)
  refine ⟨κ, hκ, b, γ, hγfix, fun t => (hγcl t).1, fun t => (hγcl t).2, ?_⟩
  refine attachCells_fixExact_of_basis K₁ H κ (fun _ => v₀) γ (fun _ => hv) hγfix
    (fun t => (hγcl t).1) (fun t => (hγcl t).2) b (fun t => hγcls t) (fun m h2 h3' => ?_)
    (exactAt3_loops K H a v₀ hv h3)
  rcases m with _ | _ | m
  · exact exactAt0_of_fixedVertex K₁ H hv
  · exact exactAt1_of_paths hP₁
  · have : 4 ≤ m + 2 := by omega
    exact exactAt_of_ge_four K₁ _ this

/-- **The `d = 2` step with a prescribed number `a` of loops**, given that `H_1` is free after
attaching them. -/
theorem step2_fixExact_of (P : K.V → List (K.E × Bool))
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1)
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    [Module.Finite (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3)] (a : ℕ)
    (hfree : Module.Free (MonoidAlgebra ℤ (WH H))
      (HomC ((attachLoops K H a v₀ hv).perm.weyl H).dG 3)) :
    ∃ (κ : Type) (_ : Finite κ)
      (γ : κ → List ((attachLoops K H a v₀ hv).E × Bool))
      (hγ : ∀ t, ∀ p ∈ γ t, ∀ h ∈ H, h • p.1 = p.1)
      (hw : ∀ t, IsWalk (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀ (γ t))
      (hcl : ∀ t, walkEnd (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀ (γ t) = v₀),
      (attachCells (attachLoops K H a v₀ hv) H κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm.FixExact
        (H : Set G) := by
  obtain ⟨κ, hκ, -, γ, hγ, hw, hcl, h⟩ := step2_fixExact_of_basis K H v₀ hv P hP h3 a hfree
  exact ⟨κ, hκ, γ, hγ, hw, hcl, h⟩

/-- **The `d = 2` step.** -/
theorem step2_fixExact (P : K.V → List (K.E × Bool))
    (hP : ∀ v, (∀ h ∈ H, h • v = v) → IsWalk K.src K.tgt v₀ (P v) ∧
      walkEnd K.src K.tgt v₀ (P v) = v ∧ ∀ p ∈ P v, ∀ h ∈ H, h • p.1 = p.1)
    (h3 : ExactAt K.perm.d (fun n => supported ℤ ℤ (K.perm.FixOf (H : Set G) n)) 3)
    [Module.IsStablyFree (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3)]
    [Module.Finite (MonoidAlgebra ℤ (WH H)) (HomC (K.perm.weyl H).dG 3)] :
    ∃ (a : ℕ) (κ : Type) (_ : Finite κ)
      (γ : κ → List ((attachLoops K H a v₀ hv).E × Bool))
      (hγ : ∀ t, ∀ p ∈ γ t, ∀ h ∈ H, h • p.1 = p.1)
      (hw : ∀ t, IsWalk (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀ (γ t))
      (hcl : ∀ t, walkEnd (attachLoops K H a v₀ hv).src (attachLoops K H a v₀ hv).tgt v₀ (γ t) = v₀),
      (attachCells (attachLoops K H a v₀ hv) H κ (fun _ => v₀) γ (fun _ => hv) hγ hw hcl).perm.FixExact
        (H : Set G) := by
  obtain ⟨a, hfree⟩ := free_after_loops K H v₀ hv
  exact ⟨a, step2_fixExact_of K H v₀ hv P hP h3 a hfree⟩

end CDCompact.OSChain
