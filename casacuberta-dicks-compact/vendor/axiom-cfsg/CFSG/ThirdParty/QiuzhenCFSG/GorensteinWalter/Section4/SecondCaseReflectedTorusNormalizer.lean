/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseReflectedTorusNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Basic.Finite.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralOddRotationCentralizer
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.TypeStar
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.Algebra.Group.Subgroup.Pointwise

import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Cyclic subgroups in a reflected dihedral centralizer

A cyclic subgroup of a reflected dihedral centralizer that contains the
central involution is contained in the rotation torus.  This is the
normality/uniqueness step used when transporting the Section-4 torus through
a semilinear centralizer.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- In a reflected dihedral pair `(T,s)` with `C(t)=T ⊔ ⟨s⟩`, every cyclic
subgroup of `C(t)` containing the involution `t` lies in `T`. -/
public theorem cyclic_subgroup_containing_involution_le_reflected_torus
    {G : Type u} [Group G] [Finite G]
    {t : G} (ht : IsInvolution t)
    (T : Subgroup G) (s : G)
    (_hTcyc : IsCyclic T) (htT : t ∈ T)
    (hsI : IsInvolution s) (hs_not_T : s ∉ T)
    (hinvT : ∀ x : G, x ∈ T → s * x * s⁻¹ = x⁻¹)
    (hC : Subgroup.centralizer ({t} : Set G) = T ⊔ Subgroup.zpowers s)
    {X : Subgroup G} (hXcyc : IsCyclic X)
    (hXcent : X ≤ Subgroup.centralizer ({t} : Set G))
    (htX : t ∈ X) :
    X ≤ T := by
  classical
  intro x hx
  by_contra hxT
  have hxsup : x ∈ T ⊔ Subgroup.zpowers s := by
    rw [← hC]
    exact hXcent hx
  have hwsq : s * s = 1 := by
    simpa [pow_two] using hsI.2
  have hcyclic_unique :
      ∀ a b : X, a ≠ 1 → a ^ 2 = 1 → b ≠ 1 → b ^ 2 = 1 → a = b := by
    let : IsCyclic X := hXcyc
    let : Fintype X := Fintype.ofFinite X
    intro a b ha ha2 hb hb2
    by_contra hab
    let S : Finset X := {1, a, b}
    have hSsub : S ⊆ ({z : X | z ^ 2 = 1} : Finset X) := by
      intro z hz
      simp only [S, Finset.mem_insert, Finset.mem_singleton] at hz
      rcases hz with rfl | rfl | rfl
      · simp
      · simpa using ha2
      · simpa using hb2
    have hcard : S.card ≤ 2 := by
      exact le_trans (Finset.card_le_card hSsub)
        (IsCyclic.card_pow_eq_one_le (α := X) (n := 2) (by norm_num))
    have h1a : (1 : X) ≠ a := by
      intro h
      exact ha h.symm
    have h1b : (1 : X) ≠ b := by
      intro h
      exact hb h.symm
    have hbad : 3 ≤ 2 := by
      simp [S, h1a, h1b, hab] at hcard
    omega
  rcases (mem_sup_zpowers_of_involution_inverts hs_not_T hwsq hinvT).mp hxsup with
    ⟨u, hu, hxu | hxu⟩
  · exfalso
    apply hxT
    rw [hxu]
    exact hu
  · have hx2 : x ^ 2 = 1 := by
      rw [hxu]
      calc
        (u * s) ^ 2 = (u * s) * (u * s) := by rw [pow_two]
        _ = u * (s * u * s⁻¹) * (s * s) := by group
        _ = u * u⁻¹ * (s * s) := by rw [hinvT u hu]
        _ = u * u⁻¹ * 1 := by rw [hwsq]
        _ = 1 := by simp
    have hx_ne : x ≠ 1 := by
      intro hx1
      apply hxT
      simp [hx1]
    have ht_ne : t ≠ 1 := ht.1
    have heq : (⟨x, hx⟩ : X) = (⟨t, htX⟩ : X) := by
      apply hcyclic_unique
      · intro h1
        apply hx_ne
        exact congrArg Subtype.val h1
      · apply Subtype.ext
        simpa [pow_two] using hx2
      · intro h1
        apply ht_ne
        exact congrArg Subtype.val h1
      · apply Subtype.ext
        simpa [pow_two] using ht.2
    have hxt : x = t := congrArg Subtype.val heq
    exact hxT (hxt ▸ htT)

end CFSG.GorensteinWalter
