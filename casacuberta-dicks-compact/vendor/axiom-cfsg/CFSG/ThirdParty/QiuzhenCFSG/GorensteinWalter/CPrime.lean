/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/CPrime.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourFixedAutomorphism
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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

namespace CFSG
end CFSG
open CFSG

/-!
# The Gorenstein--Walter `C'(Z)` set

This module isolates the normalizer vocabulary used in Part I, Lemmas 2.1 and
2.2.  Keeping it below the theorem-level files lets the Lemma 2.1 proof live in
its own module without creating an import cycle through `GW1965`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- `C'(Z)`: the inverse image in `N_G(Z)` of the set of elements of order
`1` or `2` of `N_G(Z)/C_G(Z)` (paper, Part I, p. 90).  Since the coset `xC`
has order dividing `2` iff `x² ∈ C_G(Z)`, this is the set of normalizer
elements whose square centralizes `Z`. -/
@[expose] public def cPrime {G : Type u} [Group G] (Z : Subgroup G) : Set G :=
  {x : G | x ∈ Subgroup.normalizer (Z : Set G) ∧
    x ^ 2 ∈ Subgroup.centralizer (Z : Set G)}

/-- `N_G(Z) ⊃ C'(Z)`: the strict containment appearing in Part I, Lemma 2.1. -/
@[expose] public def NormalizerContainsCPrime {G : Type u} [Group G]
    (Z : Subgroup G) : Prop :=
  cPrime Z ⊂ (Subgroup.normalizer (Z : Set G) : Set G)

/-- If a nonidentity element of a Klein four is central in the ambient group,
then every normalizer element has square centralizing the Klein four, so
`C'(Z)` is the whole normalizer. -/
public theorem cPrime_eq_normalizer_of_kleinFour_fixed_center
    {G : Type u} [Group G]
    (Z : Subgroup G) (hZ : IsKleinFour Z)
    {t : G} (htZ : t ∈ Z) (ht1 : t ≠ 1)
    (htcentral : t ∈ Subgroup.center G) :
    cPrime Z = (Subgroup.normalizer (Z : Set G) : Set G) := by
  classical
  let : IsKleinFour Z := hZ
  ext x
  constructor
  · intro hx
    exact hx.1
  · intro hx
    refine ⟨hx, ?_⟩
    let xn : Subgroup.normalizer (Z : Set G) := ⟨x, hx⟩
    let phi : MulAut Z := Z.normalizerMonoidHom xn
    let tZ : Z := ⟨t, htZ⟩
    have htZ1 : tZ ≠ 1 := by
      intro h
      apply ht1
      exact congrArg Subtype.val h
    have hfix : phi tZ = tZ := by
      apply Subtype.ext
      change x * t * x⁻¹ = t
      have hcomm : x * t = t * x :=
        Subgroup.mem_center_iff.mp htcentral x
      rw [hcomm]
      group
    have hphi2 : phi ^ 2 = 1 :=
      mulAut_sq_eq_one_of_fixed_ne_one phi htZ1 hfix
    have hmap : Z.normalizerMonoidHom (xn ^ 2) = 1 := by
      rw [map_pow]
      exact hphi2
    have hker : xn ^ 2 ∈ Z.normalizerMonoidHom.ker := hmap
    rw [Subgroup.normalizerMonoidHom_ker] at hker
    exact hker

end CFSG.GorensteinWalter
