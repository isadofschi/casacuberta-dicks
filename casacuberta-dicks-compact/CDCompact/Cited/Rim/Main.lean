/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.RingTheory.Ideal.Int
import TauCeti.RepresentationTheory.Homological.TateCohomology.Projective.Basic
import CDCompact.Cited.Rim.Statement
import TauCeti.RepresentationTheory.Homological.TateCohomology.Functoriality
import TauCeti.RepresentationTheory.AsModule

/-!
# Rim's theorem from TauCeti

`rim` ([Rim, Prop. 4.9]).
If a `ℤ[G]`-module `M` is projective over `ℤ[S]` for every Sylow subgroup `S`, it is projective
over `ℤ[G]`.

Proof, through TauCeti's Nakayama–Rim (`Rep.projective_of_isZero_res_sylow`):
* `M` is `ℤ`-projective (`Module.Projective.trans`, `ℤ[S]` being `ℤ`-free), hence
  `ℤ`-torsion-free.
* On a Sylow `P`, the restricted representation has the `ℤ[P]`-module `M`
  (`Representation.linearEquivAsModuleComp`). It is projective, hence cohomologically trivial
  (`Rep.isZero_res_of_projective`, `isZero_of_forall_isZero_res`).
-/

open CategoryTheory

namespace CDCompact.OSChain

/-- **Rim's theorem** ([Rim, Prop. 4.9]), from TauCeti's Nakayama–Rim:
a `ℤ[G]`-module that is projective over `ℤ[S]` for every Sylow subgroup `S` of the finite group
`G` is `ℤ[G]`-projective. -/
theorem rim :
    ∀ (G : Type) [Group G] [Finite G] (M : Type) [AddCommGroup M]
      [Module (MonoidAlgebra ℤ G) M],
      (∀ (p : ℕ) [Fact p.Prime] (S : Sylow p G),
        letI := restrictModule (S : Subgroup G) M
        Module.Projective (MonoidAlgebra ℤ (S : Subgroup G)) M) →
      Module.Projective (MonoidAlgebra ℤ G) M := by
  intro G _ _ M _ _ hS
  classical
  let A : Rep ℤ G := Rep.ofModuleMonoidAlgebra.obj (ModuleCat.of (MonoidAlgebra ℤ G) M)
  let e : A.ρ.asModule ≃ₗ[MonoidAlgebra ℤ G] M :=
    (Rep.equivalenceModuleMonoidAlgebra.counitIso.app
      (ModuleCat.of (MonoidAlgebra ℤ G) M)).toLinearEquiv
  -- `ℤ`-projectivity, from the Sylow `2`-subgroup
  have hZM : Module.Projective ℤ M := by
    have := Fact.mk Nat.prime_two
    let S : Sylow 2 G := Classical.arbitrary _
    letI := restrictModule (S : Subgroup G) M
    have := hS 2 S
    exact .trans ℤ (MonoidAlgebra ℤ (S : Subgroup G)) M
  have hZ : Module.Projective ℤ A.V :=
    Module.Projective.of_equiv (AddEquiv.toIntLinearEquiv
      (RestrictScalars.addEquiv ℤ (MonoidAlgebra ℤ G) M).symm)
  -- the restriction to a subgroup `P` has the restricted module
  have hres : ∀ P : Subgroup G,
      (letI := restrictModule P M; Module.Projective (MonoidAlgebra ℤ P) M) →
      Module.Projective (MonoidAlgebra ℤ P) (Rep.res P.subtype A).ρ.asModule := by
    intro P hP
    letI := restrictModule P M
    exact Module.Projective.of_equiv
      (Representation.linearEquivAsModuleComp A.ρ P.subtype (fun _ _ => rfl) e.symm)
  suffices hA : Module.Projective (MonoidAlgebra ℤ G) A.ρ.asModule from
    Module.Projective.of_equiv e
  refine Rep.projective_of_isZero_res_sylow A fun p hp _ => ?_
  have := Fact.mk hp
  let P : Sylow p G := Classical.arbitrary _
  letI : Fintype P := Fintype.ofFinite P
  have hPproj := hres P (hS p P)
  have hvan := fun n : ℤ => TauCeti.TateCohomology.isZero_of_forall_isZero_res
      (Rep.res (P : Subgroup G).subtype A)
      (fun S _ m => Rep.isZero_res_of_projective _ S m) n
  refine ⟨P, inferInstance, Or.inr ⟨(haveI := Fact.mk hp; Int.ideal_span_isMaximal_of_prime p),
    fun v hv => ?_, hvan 0, hvan (-1)⟩⟩
  have hr := Module.IsTorsionFree.isSMulRegular (R := ℤ) (M := A.V)
    (IsRegular.of_ne_zero (show (p : ℤ) ≠ 0 by exact_mod_cast hp.ne_zero))
  -- the two `ℤ`-module structures on `A.V` agree (`AddCommMonoid.subsingletonIntModule`)
  exact hr (by
    beta_reduce
    rw [smul_zero]
    convert hv using 2)

end CDCompact.OSChain
