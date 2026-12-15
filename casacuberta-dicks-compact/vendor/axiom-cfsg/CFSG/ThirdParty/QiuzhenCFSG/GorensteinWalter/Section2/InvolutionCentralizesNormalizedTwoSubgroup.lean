/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/InvolutionCentralizesNormalizedTwoSubgroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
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
# Abelian Sylow 2-subgroups centralize normalized 2-subgroups

If an involution normalizes a `2`-subgroup, their join is again a
`2`-subgroup.  In a group with abelian Sylow `2`-subgroups that join embeds
in an abelian Sylow subgroup, forcing centralization.
-/

namespace CFSG.GorensteinWalter

universe u

/-- In a finite group with abelian Sylow `2`-subgroups, an involution
centralizes every `2`-subgroup that it normalizes. -/
public theorem twoSubgroup_le_centralizer_involution_of_hasAbelianSylow
    {X : Type u} [Group X] [Finite X]
    (N : Subgroup X)
    (hSylow : ∀ S : Sylow 2 X, IsMulCommutative (S : Subgroup X))
    (hNtwo : IsPGroup 2 N)
    {t : X} (ht : IsInvolution t)
    (htnormN : t ∈ Subgroup.normalizer (N : Set X)) :
    N ≤ Subgroup.centralizer ({t} : Set X) := by
  have htOrder : orderOf t = 2 := orderOf_eq_prime ht.2 ht.1
  have hTtwo : IsPGroup 2 (Subgroup.zpowers t) := by
    refine IsPGroup.of_card (p := 2) (G := Subgroup.zpowers t) (n := 1) ?_
    rw [Nat.card_zpowers, htOrder, pow_one]
  have hTnormN : Subgroup.zpowers t ≤ Subgroup.normalizer (N : Set X) :=
    Subgroup.zpowers_le.mpr htnormN
  have hjoinTwo : IsPGroup 2 (Subgroup.zpowers t ⊔ N : Subgroup X) :=
    IsPGroup.to_sup_of_normal_right' hTtwo hNtwo hTnormN
  obtain ⟨S, hjoinS⟩ := hjoinTwo.exists_le_sylow
  let : IsMulCommutative (S : Subgroup X) := hSylow S
  intro n hn
  apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
  have hnS : n ∈ (S : Subgroup X) :=
    hjoinS (Subgroup.mem_sup_right hn)
  have htS : t ∈ (S : Subgroup X) :=
    hjoinS (Subgroup.mem_sup_left (Subgroup.mem_zpowers t))
  have hcommS :
      (⟨n, hnS⟩ : S) * ⟨t, htS⟩ =
        (⟨t, htS⟩ : S) * ⟨n, hnS⟩ :=
    (IsMulCommutative.is_comm (M := (S : Subgroup X))).comm _ _
  exact congrArg Subtype.val hcommS

end CFSG.GorensteinWalter
